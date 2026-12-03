import 'package:flutter/material.dart';
import 'package:ramajana05/core/utils/app_responsive.dart';

/// Central typography system for the portfolio.
///
/// Based on Material 3 typography roles with a custom
/// editorial type scale and responsive display styles.
abstract final class AppTextStyles {
  // ─────────────────────────────────────────────
  // Internal helpers
  // ─────────────────────────────────────────────

  static Color _foreground(BuildContext context) =>
      Theme.of(context).colorScheme.onSurface;

  static Color _muted(BuildContext context) =>
      Theme.of(context).colorScheme.onSurfaceVariant;

  static double _fluid(
    BuildContext context, {
    required double min,
    required double max,
  }) =>
      AppResponsive.fluidFontSize(
        context,
        min: min,
        max: max,
      );

  // ─────────────────────────────────────────────
  // Display
  // ─────────────────────────────────────────────

  static TextStyle displayLarge(BuildContext context) {
    return TextStyle(
      fontSize: _fluid(context, min: 40, max: 72),
      fontWeight: FontWeight.w700,
      letterSpacing: 4,
      height: 1.1,
      color: _foreground(context),
    );
  }

  static TextStyle displayMedium(BuildContext context) {
    return TextStyle(
      fontSize: _fluid(context, min: 32, max: 48),
      fontWeight: FontWeight.w800,
      letterSpacing: -1,
      height: 1.15,
      color: _foreground(context),
    );
  }

  // ─────────────────────────────────────────────
  // Headlines
  // ─────────────────────────────────────────────

  static TextStyle headlineLarge(BuildContext context) {
    return TextStyle(
      fontSize: _fluid(context, min: 28, max: 40),
      fontWeight: FontWeight.w700,
      letterSpacing: 2,
      height: 1.2,
      color: _foreground(context),
    );
  }

  static TextStyle headlineMedium(BuildContext context) {
    return TextStyle(
      fontSize: _fluid(context, min: 24, max: 32),
      fontWeight: FontWeight.w700,
      letterSpacing: 1,
      height: 1.3,
      color: _foreground(context),
    );
  }

  static TextStyle headlineSmall(BuildContext context) {
    return TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.5,
      height: 1.4,
      color: _foreground(context),
    );
  }

  // ─────────────────────────────────────────────
  // Titles
  // ─────────────────────────────────────────────

  static TextStyle titleLarge(BuildContext context) {
    return TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.5,
      height: 1.4,
      color: _foreground(context),
    );
  }

  static TextStyle titleMedium(BuildContext context) {
    return TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.25,
      height: 1.5,
      color: _foreground(context),
    );
  }

  // ─────────────────────────────────────────────
  // Body
  // ─────────────────────────────────────────────

  static TextStyle bodyLarge(BuildContext context) {
    return TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w400,
      height: 1.7,
      color: _muted(context),
    );
  }

  static TextStyle bodyMedium(BuildContext context) {
    return TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      height: 1.6,
      color: _muted(context),
    );
  }

  static TextStyle bodySmall(BuildContext context) {
    return TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      height: 1.5,
      color: _muted(context),
    );
  }

  // ─────────────────────────────────────────────
  // Labels
  // ─────────────────────────────────────────────

  static TextStyle labelLarge(BuildContext context) {
    return TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.5,
      height: 1.4,
      color: _foreground(context),
    );
  }

  static TextStyle labelSmall(BuildContext context) {
    return TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w700,
      letterSpacing: 2,
      height: 1.4,
      color: _muted(context),
    );
  }

  static TextStyle decorativeDisplay(BuildContext context) {
    return TextStyle(
      color: Theme.of(context).colorScheme.onSurface,
      fontSize: 90,
      fontWeight: FontWeight.w900,
      height: 1,
      letterSpacing: -3,
    );
  }
}
