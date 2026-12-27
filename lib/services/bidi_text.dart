// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:flutter/widgets.dart';

/// Hält Technisches wie „1920×1080 · 0:12“ oder „128 kbps“ in Sprachen, die von
/// rechts nach links laufen, in der richtigen Reihenfolge.
///
/// Ohne Isolierung (LRI…PDI) sortiert der Bidi-Algorithmus die Teile um, aus
/// „128 kbps“ wird „kbps 128“. In allen anderen Sprachen bleibt der Text
/// unverändert, damit dort keine unsichtbaren Zeichen in Feldern stehen.
String isolateLtr(BuildContext context, String text) =>
    Directionality.of(context) == TextDirection.rtl
    ? '\u2066$text\u2069'
    : text;
