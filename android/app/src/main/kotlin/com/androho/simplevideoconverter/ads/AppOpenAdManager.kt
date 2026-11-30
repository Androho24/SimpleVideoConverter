package com.androho.simplevideoconverter.ads

import android.app.Activity
import android.app.Application
import android.content.Context

/**
 * Interface für den nativen UMP-Consent-Flow.
 *
 * Hinweis: Die frühere App-Open-Ad (App-Start-Ad) wurde entfernt. Der Manager
 * verwaltet nur noch den UMP-Consent-Flow und das Privacy-Options-Formular.
 * Die Next-Gen-SDK-Initialisierung erfolgt anschließend in Flutter.
 */
interface AppOpenAdManager {

    /** Initialisiert den Manager mit der Application-Instanz. */
    fun initialize(application: Application)

    /**
     * Fragt beim App-Start ohne Oberfläche den Consent-Status ab und meldet, ob
     * Anzeigen schon erlaubt sind. Bei Pro-Nutzern übersprungen (false).
     */
    fun updateConsent(activity: Activity, onReady: (canRequestAds: Boolean) -> Unit)

    /**
     * Zeigt das Consent-Formular, falls nötig — aufgerufen, wenn die erste
     * Werbung erscheinen soll. Pro-Nutzer bekommen es nie (false).
     */
    fun showConsentFormIfRequired(activity: Activity, onDone: (canRequestAds: Boolean) -> Unit)

    /** Gibt zurück ob der User seinen Datenschutz-Consent anpassen kann (EU/CCPA). */
    fun isPrivacyOptionsRequired(context: Context): Boolean

    /** Zeigt das UMP Privacy Options Formular (für Settings-Screen). */
    fun showPrivacyOptionsForm(activity: Activity, onDone: (canRequestAds: Boolean) -> Unit)
}
