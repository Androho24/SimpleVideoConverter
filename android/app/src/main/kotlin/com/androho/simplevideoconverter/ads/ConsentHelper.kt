package com.androho.simplevideoconverter.ads

import android.app.Activity
import android.util.Log
import com.google.android.ump.ConsentRequestParameters
import com.google.android.ump.UserMessagingPlatform

/**
 * Verwaltet den GDPR/CCPA-Einwilligungsfluss via Google UMP SDK, in zwei
 * Schritten:
 *
 * 1. [updateConsentInfo] beim App-Start, ohne Oberfläche: Klärt, ob ein Dialog
 *    nötig ist, und frischt einen gespeicherten Consent auf. Bestandsnutzer und
 *    Nicht-EU-Nutzer dürfen danach schon Werbung anfragen.
 * 2. [showFormIfRequired] erst, wenn die erste Werbung erscheinen soll (beim
 *    Öffnen des Konvertierungs-Screens). Der Dialog direkt nach der
 *    Installation hat Nutzer vergrault, bevor sie die App gesehen hatten.
 *
 * Beides vor der Next-Gen-SDK-Initialisierung; die Activity braucht das
 * Formular. Bei einem Update-Fehler zählt nur der zuletzt gecachte Status;
 * ohne gültigen Status werden keine Ads angefragt.
 */
object ConsentHelper {

    private const val TAG = "ConsentHelper"

    // Debug-Einstellungen: NUR für Tests aktivieren!
    // Geräte-Hash beim ersten Start aus Logcat kopieren:
    // Suche nach: "Use ConsentDebugSettings.Builder().addTestDeviceHashedId(...)"
    //
    // val debugSettings = ConsentDebugSettings.Builder(activity)
    //     .setDebugGeography(ConsentDebugSettings.DebugGeography.DEBUG_GEOGRAPHY_EEA)
    //     .addTestDeviceHashedId("DEIN_GERAETE_HASH_HIER")
    //     .build()
    // ... ConsentRequestParameters.Builder().setConsentDebugSettings(debugSettings)
    private fun params() = ConsentRequestParameters.Builder()
        .setTagForUnderAgeOfConsent(false)
        .build()

    /**
     * Fragt den Consent-Status ab, ohne ein Formular zu zeigen.
     *
     * @param onDone canRequestAds = ob jetzt schon Werbung erlaubt ist
     *               (gültiger Consent oder kein Dialog-Land)
     */
    fun updateConsentInfo(activity: Activity, onDone: (canRequestAds: Boolean) -> Unit) {
        val consentInformation = UserMessagingPlatform.getConsentInformation(activity)
        consentInformation.requestConsentInfoUpdate(
            activity,
            params(),
            {
                Log.d(TAG, "ConsentInfoUpdate erfolgreich. Status: ${consentInformation.consentStatus}, " +
                    "canRequestAds: ${consentInformation.canRequestAds()}")
                onDone(consentInformation.canRequestAds())
            },
            { requestConsentError ->
                // Nur mit einem bereits gültigen, gecachten Consent fortfahren.
                Log.w(TAG, "ConsentInfoUpdate fehlgeschlagen: ${requestConsentError.errorCode} - ${requestConsentError.message}")
                onDone(consentInformation.canRequestAds())
            }
        )
    }

    /**
     * Zeigt das Consent-Formular, falls UMP es verlangt (erste Nutzung in der
     * EU, abgelaufener oder geänderter Consent). Sonst kehrt es sofort zurück.
     * Setzt einen vorherigen [updateConsentInfo] voraus; ist der gescheitert
     * (offline), versucht es ihn hier erneut.
     */
    fun showFormIfRequired(activity: Activity, onDone: (canRequestAds: Boolean) -> Unit) {
        val consentInformation = UserMessagingPlatform.getConsentInformation(activity)
        val showForm = {
            UserMessagingPlatform.loadAndShowConsentFormIfRequired(activity) { formError ->
                if (formError != null) {
                    Log.w(TAG, "Consent-Formular-Fehler: ${formError.errorCode} - ${formError.message}")
                }
                val canShowAds = consentInformation.canRequestAds()
                Log.d(TAG, "Consent-Formular durch. canShowAds=$canShowAds")
                onDone(canShowAds)
            }
        }
        if (consentInformation.isConsentFormAvailable) {
            showForm()
            return
        }
        // Start-Abfrage gescheitert oder noch nicht durch: nachholen.
        consentInformation.requestConsentInfoUpdate(
            activity,
            params(),
            { showForm() },
            { requestConsentError ->
                Log.w(TAG, "ConsentInfoUpdate fehlgeschlagen: ${requestConsentError.errorCode} - ${requestConsentError.message}")
                onDone(consentInformation.canRequestAds())
            }
        )
    }
}
