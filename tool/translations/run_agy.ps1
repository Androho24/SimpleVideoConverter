<#
.SYNOPSIS
  Uebersetzt oder prueft Sprachen headless ueber die Antigravity CLI (agy), eine Sprache pro Lauf.

.DESCRIPTION
  -Engine codex nimmt statt agy die Codex CLI (Sandbox: Schreiben nur im Projektordner, kein Netz).

  -Task uebersetzung   PROMPT_1, nur Sprachen mit TODO-TRANSLATE-Markierung
  -Task gegenpruefung  PROMPT_2, frisch uebersetzte Sprachen durch ein anderes Modell pruefen
  -Task nachpruefung   PROMPT_3, veroeffentlichte Sprachen vorsichtig nachpruefen

  Die Antwort (Bericht) landet in session-reports/translation/<task>_<code>.md. Danach laeuft
  check_translations.py. Bei -Task gegen-/nachpruefung werden Sprachen mit Bericht uebersprungen
  (ausser mit -Force), ein abgebrochener Durchgang laesst sich also mit demselben Befehl fortsetzen.

.EXAMPLE
  .\tool\translations\run_agy.ps1 -Languages af
.EXAMPLE
  .\tool\translations\run_agy.ps1 -Task gegenpruefung -Languages af,ar -Model gemini-4-carbon-high
.EXAMPLE
  .\tool\translations\run_agy.ps1 -DryRun
#>
param(
    [ValidateSet("uebersetzung", "gegenpruefung", "nachpruefung")]
    [string]$Task = "uebersetzung",
    [string[]]$Languages,
    [int]$Parallel = 4,
    [ValidateSet("agy", "codex")]
    [string]$Engine = "agy",
    [string]$Model,
    [string]$Mode = "accept-edits",
    [string]$Timeout = "45m",
    [int]$MinQuota = 10,
    [int]$Retries = 1,
    [switch]$Force,
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"
$root = (Resolve-Path (Join-Path $PSScriptRoot "..\..")).Path
$arbDir = Join-Path $root "lib\l10n"
$logDir = Join-Path $root "session-reports\translation"
$checkScript = Join-Path $root "tool\translations\check_translations.py"
New-Item -ItemType Directory -Force -Path $logDir | Out-Null
if (-not $Model) { $Model = if ($Engine -eq "codex") { "gpt-6.2-sol" } else { "gemini-4-neon-high" } }
$agy = (Get-Command $Engine -ErrorAction Stop | Select-Object -First 1).Source
# "codex usage" gibt es nicht, dort laeuft es ohne Kontingent-Pruefung.
if ($Engine -eq "codex") { $MinQuota = 0 }

$prompts = @{
    uebersetzung  = "PROMPT_1_uebersetzen.md"
    gegenpruefung = "PROMPT_2_gegenpruefung.md"
    nachpruefung  = "PROMPT_3_nachpruefung.md"
}
if (-not $Languages) {
    $Languages = @(Get-ChildItem $arbDir -Filter "app_*.arb" | ForEach-Object { $_.BaseName.Substring(4) } | Where-Object { $_ -ne "en" })
}
# Erlaubt auch "-Languages nl,da" als ein String.
$Languages = @($Languages | ForEach-Object { $_ -split "," } | ForEach-Object { $_.Trim() } | Where-Object { $_ })

function Get-TodoCount([string]$code) {
    $file = Join-Path $arbDir "app_$code.arb"
    return @(Select-String -LiteralPath $file -SimpleMatch "TODO-TRANSLATE").Count
}

function Test-Report([string]$code) {
    $file = Join-Path $logDir "${Task}_$code.md"
    return (Test-Path -LiteralPath $file) -and (Get-Item -LiteralPath $file).Length -gt 0
}

# Offen heisst: noch Markierungen (Uebersetzung) bzw. noch kein Bericht (Pruefungen).
function Test-Open([string]$code) {
    if ($Task -eq "uebersetzung") { return (Get-TodoCount $code) -gt 0 }
    return -not (Test-Report $code)
}

$todo = @()
foreach ($c in $Languages) {
    $file = Join-Path $arbDir "app_$c.arb"
    if (-not (Test-Path -LiteralPath $file)) { Write-Warning "Unbekannte Sprache: $c (keine $file)"; continue }
    if ($Force -or (Test-Open $c)) { $todo += $c } else { Write-Host "uebersprungen (nichts offen): $c" }
}
if ($todo.Count -eq 0) { Write-Host "Nichts zu tun."; return }

# Sitzungs-Einstellungen je Sprache: erlauben genau den Aufruf des Pruefskripts fuer diese Sprache.
# Headless kann agy nicht nachfragen und lehnt andere Shell-Befehle automatisch ab.
function Get-SettingsPath([string]$code) {
    return Join-Path $logDir ".agy_settings_${Task}_$code.json"
}

function Write-AgySettings([string]$code) {
    $allow = @(
        "command(python tool/translations/check_translations.py $code)",
        "command(python tool\translations\check_translations.py $code)",
        "command(python .\tool\translations\check_translations.py $code)",
        "command(python ./tool/translations/check_translations.py $code)"
    )
    $json = @{ permissions = @{ allow = $allow } } | ConvertTo-Json -Depth 4
    [IO.File]::WriteAllText((Get-SettingsPath $code), $json, (New-Object Text.UTF8Encoding $false))
}

function Get-AgyArguments([string]$code) {
    $prompt = "Lies die Datei tool/translations/$($prompts[$Task]) vollstaendig und fuehre die Anweisungen darin aus. " +
              "SPRACHE: $code (Datei lib/l10n/app_$code.arb). Bearbeite nur diese eine Sprache. " +
              "Fuehre das Pruefskript genau so aus: python tool/translations/check_translations.py $code"
    if ($Engine -eq "codex") {
        # Ohne die Nutzer-Konfiguration: deren MCP-Server (Browser, Unity) braucht hier niemand.
        $report = Join-Path $logDir "${Task}_$code.md"
        $codexPrompt = $prompt + " Dateien darfst du ueber die Shell lesen und gezielt aendern. Session-Reports und Memory aus AGENTS.md entfallen."
        # windows.sandbox muss dann mit: Sonst faellt die Sandbox auf "nur lesen" zurueck und jeder Befehl scheitert.
        return (@("exec", "--ignore-user-config", "-c", "windows.sandbox=elevated", "-c", "approval_policy=never", "--ephemeral", "--sandbox", "workspace-write", "--color", "never",
            "--model", $Model, "--effort", "high", "--cd", "`"$root`"", "-o", "`"$report`"", "`"$codexPrompt`"") -join " ")
    }
    $a = @("-p", "`"$prompt`"", "--print-timeout", $Timeout, "--settings", "`"$(Get-SettingsPath $code)`"")
    if ($Mode) { $a += @("--mode", $Mode) }
    if ($Model) { $a += @("--model", $Model) }
    return ($a -join " ")
}

# Niedrigstes Kontingent der Modellgruppe aus "agy usage" (5 Stunden / Woche) samt Ruecksetzzeit, $null wenn unbekannt.
$quotaGroup = if ($Model -like "gemini*") { "Gemini*" } else { "Claude*" }
function Get-ModelQuota {
    $ErrorActionPreference = "Continue"
    try { $lines = & $agy usage 2>$null } catch { return $null }
    $lowest = $null
    foreach ($line in $lines) {
        $f = "$line" -split "`t"
        if ($f.Count -lt 3 -or $f[0] -notlike $quotaGroup -or $f[2] -notmatch '^(\d+)%') { continue }
        $percent = [int]$Matches[1]
        $reset = $null
        if ($f.Count -ge 4 -and $f[3].Trim()) {
            try { $reset = [DateTimeOffset]::Parse($f[3].Trim(), [Globalization.CultureInfo]::InvariantCulture).LocalDateTime } catch { }
        }
        if ($null -eq $lowest -or $percent -lt $lowest.Percent) {
            $lowest = @{ Percent = $percent; Reset = $reset; Name = $f[1] }
        }
    }
    return $lowest
}

Write-Host ("{0} Sprache(n), bis zu {1} parallel: {2}" -f $todo.Count, $Parallel, ($todo -join ", "))
if ($DryRun) {
    foreach ($c in $todo) { Write-Host "$Engine $(Get-AgyArguments $c)" }
    return
}

# Leere Datei als stdin, damit sich parallele Laeufe nicht die Konsole teilen.
$emptyInput = Join-Path $logDir ".empty_stdin_${Engine}_${Task}_$PID.txt"
Set-Content -LiteralPath $emptyInput -Value "" -NoNewline

$running = @{}
$results = @()
$attempts = @{}
$next = 0
$started = Get-Date
$pauseUntil = [datetime]::MinValue
$lastQuotaCheck = [datetime]::MinValue

while ($next -lt $todo.Count -or $running.Count -gt 0) {
    # Vor dem Start neuer Sprachen das Kontingent pruefen (hoechstens einmal pro Minute).
    # Liegt es unter -MinQuota, starten keine neuen Laeufe bis zur Ruecksetzzeit; laufende werden fertig.
    if ($MinQuota -gt 0 -and $next -lt $todo.Count -and $running.Count -lt $Parallel -and
        (Get-Date) -ge $pauseUntil -and ((Get-Date) - $lastQuotaCheck).TotalSeconds -ge 60) {
        $lastQuotaCheck = Get-Date
        $q = Get-ModelQuota
        if ($q -and $q.Percent -lt $MinQuota) {
            $pauseUntil = if ($q.Reset -and $q.Reset -gt (Get-Date)) { $q.Reset.AddMinutes(2) } else { (Get-Date).AddMinutes(15) }
            Write-Host ("[{0:HH:mm:ss}] Kontingent '{1}' bei {2}% - keine neuen Laeufe bis {3:dd.MM. HH:mm}" -f `
                (Get-Date), $q.Name, $q.Percent, $pauseUntil)
        }
    }

    while ($next -lt $todo.Count -and $running.Count -lt $Parallel -and (Get-Date) -ge $pauseUntil) {
        $c = $todo[$next]; $next++
        $attempts[$c] = 1 + [int]$attempts[$c]
        # codex schreibt den Bericht selbst (-o), seine Ausgabe ist nur der Verlauf.
        $out = Join-Path $logDir $(if ($Engine -eq "codex") { "${Task}_$c.codex.log" } else { "${Task}_$c.md" })
        $err = Join-Path $logDir "${Task}_$c.err.log"
        Write-AgySettings $c
        $p = Start-Process -FilePath $agy -ArgumentList (Get-AgyArguments $c) -WorkingDirectory $root `
            -RedirectStandardInput $emptyInput -RedirectStandardOutput $out -RedirectStandardError $err `
            -NoNewWindow -PassThru
        $null = $p.Handle  # sonst liefert ExitCode spaeter manchmal $null
        $running[$c] = @{ Process = $p; Start = Get-Date }
        Write-Host ("[{0:HH:mm:ss}] gestartet: {1}" -f (Get-Date), $c)
    }

    Start-Sleep -Seconds 5

    foreach ($c in @($running.Keys)) {
        $p = $running[$c].Process
        if (-not $p.HasExited) { continue }
        $minutes = [math]::Round(((Get-Date) - $running[$c].Start).TotalMinutes, 1)
        $running.Remove($c)

        $out = Join-Path $logDir "${Task}_$c.md"
        $err = Join-Path $logDir "${Task}_$c.err.log"
        if ((Test-Path -LiteralPath $err) -and (Get-Item -LiteralPath $err).Length -eq 0) { Remove-Item -LiteralPath $err }
        Remove-Item -LiteralPath (Get-SettingsPath $c) -ErrorAction SilentlyContinue
        $report = if ((Test-Path -LiteralPath $out) -and (Get-Item -LiteralPath $out).Length -gt 0) { "ja" } else { "LEER" }

        $todoLeft = Get-TodoCount $c
        $ErrorActionPreference = "Continue"
        & python $checkScript $c --quiet | Out-Null
        $ErrorActionPreference = "Stop"
        $check = if ($LASTEXITCODE -eq 0) { "OK" } else { "FEHLER" }

        Write-Host ("[{0:HH:mm:ss}] fertig: {1}  (Versuch {2}, Exit {3}, {4} min, TODO {5}, Pruefskript {6}, Bericht {7})" -f `
            (Get-Date), $c, $attempts[$c], $p.ExitCode, $minutes, $todoLeft, $check, $report)

        # Abgebrochen (z. B. Kontingent erschoepft)? Dann spaeter noch einmal einplanen.
        if ((Test-Open $c) -and $attempts[$c] -le $Retries) {
            $todo += $c
            $lastQuotaCheck = [datetime]::MinValue  # vor dem naechsten Start Kontingent sofort pruefen
            Write-Host ("[{0:HH:mm:ss}] {1}: noch offen - erneut eingeplant" -f (Get-Date), $c)
            continue
        }

        $results += [pscustomobject]@{
            Sprache = $c; Versuche = $attempts[$c]; ExitCode = $p.ExitCode; Minuten = $minutes
            TodoUebrig = $todoLeft; Pruefskript = $check; Bericht = $report
        }
    }
}

Remove-Item -LiteralPath $emptyInput -ErrorAction SilentlyContinue
Write-Host ""
Write-Host ("Gesamtdauer: {0} min" -f [math]::Round(((Get-Date) - $started).TotalMinutes, 1))
$results | Sort-Object Sprache | Format-Table -AutoSize
$bad = @($results | Where-Object { $_.ExitCode -ne 0 -or $_.TodoUebrig -gt 0 -or $_.Pruefskript -ne "OK" -or $_.Bericht -ne "ja" })
if ($bad.Count -gt 0) {
    Write-Host ("Nochmal starten (gleicher Befehl uebernimmt nur offene Sprachen): {0}" -f (($bad.Sprache) -join ", "))
}
