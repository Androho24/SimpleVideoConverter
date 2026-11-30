package com.androho.simplevideoconverter.ads

import android.content.Context

/**
 * Pro-Status, wie ihn Flutter über `shared_preferences` speichert
 * (`PreferencesService.setIsPro`, Datei `FlutterSharedPreferences`, Präfix
 * `flutter.`).
 */
object ProStatus {
    fun isPro(context: Context): Boolean =
        context.getSharedPreferences("FlutterSharedPreferences", Context.MODE_PRIVATE)
            .getBoolean("flutter.isPro", false)
}
