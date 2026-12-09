import 'package:flutter/material.dart';

/// Theme tokens for FaithDuke Movies.
///
/// Dark-first: the charcoal palette is the primary experience. The light
/// branch keeps a warm cream tone so the identity holds up if a user flips
/// the theme.
class AppTheme {
  final bool isDark;

  const AppTheme._(this.isDark);

  static AppTheme of(BuildContext context) =>
      AppTheme._(Theme.of(context).brightness == Brightness.dark);

  Color get background    => isDark ? const Color(0xFF16130F) : const Color(0xFFFBF7EF);
  Color get card          => isDark ? const Color(0xFF221E18) : const Color(0xFFF2EBDD);
  Color get textPrimary   => isDark ? const Color(0xFFF5EEE2) : const Color(0xFF221C14);
  Color get textSecondary => isDark ? const Color(0xFFA69C8C) : const Color(0xFF8A8172);
  Color get iconBg        => isDark ? Colors.white10           : const Color(0xFFEAE1D0);
  Color get progressTrack => isDark ? Colors.white10           : const Color(0xFFEAE1D0);
  Color get inputBg       => isDark ? const Color(0xFF221E18)  : const Color(0xFFF2EBDD);

  Color get themeToggleBg       => isDark ? const Color(0xFF221E18) : const Color(0xFFEAE1D0);
  Color get themeToggleSelected => isDark ? const Color(0xFF342C20) : Colors.white;

  // Hero section — overlaid on movie poster.
  Color get heroTopGradient => isDark ? const Color(0xFF100D09) : const Color(0xFFFBF7EF);
  Color get heroIcon        => isDark ? Colors.white            : const Color(0xFF221C14);
  Color get heroPillFill    => const Color(0xFFFF9E2C);
  Color get heroPillText    => Colors.black;
  Color get heroPillBorder  => isDark
      ? Colors.white.withValues(alpha: 0.30)
      : Colors.black.withValues(alpha: 0.30);
}
