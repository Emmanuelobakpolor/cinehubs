import 'package:flutter/material.dart';

/// FaithDuke Movies — deep purple surfaces with a magenta accent, tuned to
/// blend with the brand logo (purple background, orange→magenta play mark).
///
/// The app is dark-first. A few legacy names (`background`, `textDark`,
/// `inputBg`, …) are kept so the rest of the codebase keeps compiling, but
/// their values now describe the purple palette.
class AppColors {
  // ── Brand ──────────────────────────────────────────────────────────────
  static const Color primary = Color(0xFFE5389E);      // magenta (logo mark)
  static const Color primaryDark = Color(0xFFBF2A82);  // deep magenta
  static const Color primarySoft = Color(0xFFFF6FC1);  // light magenta
  static const Color accentOrange = Color(0xFFF5A623); // orange (logo mark top)

  // Gradient that mirrors the logo's play mark (orange → magenta).
  static const List<Color> brandGradient = [
    Color(0xFFF5A623),
    Color(0xFFE5389E),
  ];

  // ── Surfaces (deep purple) ─────────────────────────────────────────────
  static const Color background = Color(0xFF170F2B);   // app background
  static const Color surface = Color(0xFF231641);      // raised panels
  static const Color cardDark = Color(0xFF241640);     // cards
  static const Color darkBg = Color(0xFF0E0820);       // deepest (splash/nav)

  // ── Text ───────────────────────────────────────────────────────────────
  static const Color textDark = Color(0xFFF3EEFB);     // primary text (near-white)
  static const Color textGrey = Color(0xFFA79BC4);     // secondary (lavender-grey)
  static const Color textLight = Color(0xFF6E6294);    // tertiary / hints

  static const Color inputBg = Color(0xFF241640);
  static const Color errorRed = Color(0xFFE2524A);
  static const Color successGreen = Color(0xFF4CAF50);
  static const Color divider = Color(0xFF342552);
}
