import 'package:flutter/material.dart';

/// Theme tokens for FaithDuke Movies.
///
/// Dark-first: a deep-purple palette that blends with the brand logo. The
/// light branch keeps a soft lavender tone so the identity holds up if a user
/// flips the theme.
class AppTheme {
  final bool isDark;

  const AppTheme._(this.isDark);

  static AppTheme of(BuildContext context) =>
      AppTheme._(Theme.of(context).brightness == Brightness.dark);

  Color get background    => isDark ? const Color(0xFF170F2B) : const Color(0xFFF6F2FD);
  Color get card          => isDark ? const Color(0xFF241640) : const Color(0xFFEDE6FA);
  Color get textPrimary   => isDark ? const Color(0xFFF3EEFB) : const Color(0xFF1F1636);
  Color get textSecondary => isDark ? const Color(0xFFA79BC4) : const Color(0xFF7A6EA0);
  Color get iconBg        => isDark ? Colors.white10           : const Color(0xFFE3D9F6);
  Color get progressTrack => isDark ? Colors.white10           : const Color(0xFFE3D9F6);
  Color get inputBg       => isDark ? const Color(0xFF241640)  : const Color(0xFFEDE6FA);

  Color get themeToggleBg       => isDark ? const Color(0xFF241640) : const Color(0xFFE3D9F6);
  Color get themeToggleSelected => isDark ? const Color(0xFF3A2860) : Colors.white;

  // Hero section — overlaid on movie poster.
  Color get heroTopGradient => isDark ? const Color(0xFF0E0820) : const Color(0xFFF6F2FD);
  Color get heroIcon        => isDark ? Colors.white            : const Color(0xFF1F1636);
  Color get heroPillFill    => const Color(0xFFE5389E);
  Color get heroPillText    => Colors.white;
  Color get heroPillBorder  => isDark
      ? Colors.white.withValues(alpha: 0.30)
      : Colors.black.withValues(alpha: 0.30);
}
