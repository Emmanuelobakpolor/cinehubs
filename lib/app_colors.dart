import 'package:flutter/material.dart';

/// FaithDuke Movies — warm amber on charcoal.
///
/// The app is dark-first now, so most of these values describe the dark
/// surfaces. A few legacy names (`background`, `textDark`, `inputBg`, …) are
/// kept so the rest of the codebase keeps compiling, but their values have
/// been retuned to the new palette.
class AppColors {
  // ── Brand ──────────────────────────────────────────────────────────────
  static const Color primary = Color(0xFFFF9E2C);      // warm amber
  static const Color primaryDark = Color(0xFFE07E12);  // deep amber
  static const Color primarySoft = Color(0xFFFFC46B);  // light amber highlight

  // ── Surfaces (charcoal) ────────────────────────────────────────────────
  static const Color background = Color(0xFF16130F);   // app background
  static const Color surface = Color(0xFF211C15);      // raised panels
  static const Color cardDark = Color(0xFF221E18);     // cards
  static const Color darkBg = Color(0xFF100D09);       // deepest (splash/nav)

  // ── Text (cream / warm grey) ───────────────────────────────────────────
  static const Color textDark = Color(0xFFF5EEE2);     // primary text (cream)
  static const Color textGrey = Color(0xFFA69C8C);     // secondary (warm grey)
  static const Color textLight = Color(0xFF6E665A);    // tertiary / hints

  static const Color inputBg = Color(0xFF221E18);
  static const Color errorRed = Color(0xFFE2524A);
  static const Color successGreen = Color(0xFF4CAF50);
  static const Color divider = Color(0xFF2E281F);
}
