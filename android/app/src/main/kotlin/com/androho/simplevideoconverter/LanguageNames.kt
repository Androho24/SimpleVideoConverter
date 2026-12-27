// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

package com.androho.simplevideoconverter

import java.util.Locale
import java.util.MissingResourceException

/**
 * Sprachnamen für Tonspuren aus Androids eigenen Daten. So braucht die App
 * keine Namen für alle Sprachen in allen Übersetzungen.
 */
object LanguageNames {
    /**
     * MKV und MP4 nennen Sprachen nach ISO 639-2, für diese hier meist mit dem
     * bibliografischen Kürzel (`ger` statt `deu`), das Java nicht kennt.
     */
    private val bibliographic = mapOf(
        "alb" to "sq", "arm" to "hy", "baq" to "eu", "bur" to "my", "chi" to "zh",
        "cze" to "cs", "dut" to "nl", "fre" to "fr", "geo" to "ka", "ger" to "de",
        "gre" to "el", "ice" to "is", "mac" to "mk", "mao" to "mi", "may" to "ms",
        "per" to "fa", "rum" to "ro", "slo" to "sk", "tib" to "bo", "wel" to "cy",
    )

    private val threeToTwoLetters by lazy {
        val codes = HashMap<String, String>(bibliographic)
        for (code in Locale.getISOLanguages()) {
            try {
                codes.putIfAbsent(Locale(code).isO3Language, code)
            } catch (_: MissingResourceException) {
            }
        }
        codes
    }

    /** Namen in der Sprache [displayTag]; unbekannte Kürzel fehlen im Ergebnis. */
    fun resolve(codes: List<String>, displayTag: String): Map<String, String> {
        val display = Locale.forLanguageTag(displayTag)
        return codes.mapNotNull { code ->
            val locale = Locale.forLanguageTag(threeToTwoLetters[code] ?: code)
            val name = locale.getDisplayName(display)
            if (locale.language.isEmpty() || name.isEmpty() || name == locale.language) {
                null
            } else {
                // Viele Sprachen schreiben Sprachnamen klein, hier stehen sie
                // aber am Anfang eines Menüeintrags.
                code to name.replaceFirstChar { it.titlecase(display) }
            }
        }.toMap()
    }
}
