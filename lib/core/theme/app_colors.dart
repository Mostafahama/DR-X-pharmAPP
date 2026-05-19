import 'package:flutter/material.dart';

/// Aqueous Palette — The Liquid Control Tower Design System
abstract final class AppColors {
  // ── Primary & Action ──────────────────────────────────────────────────────
  static const Color primary = Color(0xFF0050CB);
  static const Color primaryContainer = Color(0xFF0066FF);
  static const Color surfaceTint = Color(0xFF0054D6);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryFixed = Color(0xFFDAE1FF);
  static const Color primaryFixedDim = Color(0xFFB3C5FF);
  static const Color onPrimaryFixed = Color(0xFF001849);
  static const Color onPrimaryFixedVariant = Color(0xFF003FA4);
  static const Color onPrimaryContainer = Color(0xFFF8F7FF);
  static const Color inversePrimary = Color(0xFFB3C5FF);

  // ── Secondary ─────────────────────────────────────────────────────────────
  static const Color secondary = Color(0xFF515F74);
  static const Color secondaryContainer = Color(0xFFD5E3FC);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color onSecondaryContainer = Color(0xFF57657A);
  static const Color secondaryFixed = Color(0xFFD5E3FC);
  static const Color secondaryFixedDim = Color(0xFFB9C7DF);
  static const Color onSecondaryFixed = Color(0xFF0D1C2E);
  static const Color onSecondaryFixedVariant = Color(0xFF3A485B);

  // ── Tertiary (Success / Green) ─────────────────────────────────────────────
  static const Color tertiary = Color(0xFF006645);
  static const Color tertiaryContainer = Color(0xFF008259);
  static const Color onTertiary = Color(0xFFFFFFFF);
  static const Color onTertiaryContainer = Color(0xFFE1FFEC);
  static const Color tertiaryFixed = Color(0xFF6FFBBE);
  static const Color tertiaryFixedDim = Color(0xFF4EDEA3);
  static const Color onTertiaryFixed = Color(0xFF002113);
  static const Color onTertiaryFixedVariant = Color(0xFF005236);

  // ── Error / Urgent ────────────────────────────────────────────────────────
  static const Color error = Color(0xFFBA1A1A);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color onErrorContainer = Color(0xFF93000A);

  // ── Surface Layers (Tonal Layering) ──────────────────────────────────────
  /// Base Layer — screen background
  static const Color surface = Color(0xFFF7F9FB);
  /// Deepened surface — input fields, sidebars
  static const Color surfaceContainerLow = Color(0xFFF2F4F6);
  /// Card / interactive elements
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  /// Sections, dividers
  static const Color surfaceContainer = Color(0xFFECEEF0);
  /// Elevated sections
  static const Color surfaceContainerHigh = Color(0xFFE6E8EA);
  /// Highest elevation
  static const Color surfaceContainerHighest = Color(0xFFE0E3E5);
  static const Color surfaceVariant = Color(0xFFE0E3E5);
  static const Color surfaceDim = Color(0xFFD8DADC);
  static const Color surfaceBright = Color(0xFFF7F9FB);

  // ── Text / Content ────────────────────────────────────────────────────────
  static const Color onSurface = Color(0xFF191C1E);
  static const Color onSurfaceVariant = Color(0xFF424656);
  static const Color onBackground = Color(0xFF191C1E);
  static const Color background = Color(0xFFF7F9FB);

  // ── Outline ───────────────────────────────────────────────────────────────
  static const Color outline = Color(0xFF727687);
  static const Color outlineVariant = Color(0xFFC2C6D8);

  // ── Inverse ───────────────────────────────────────────────────────────────
  static const Color inverseOnSurface = Color(0xFFEFF1F3);
  static const Color inverseSurface = Color(0xFF2D3133);

  // ── Semantic Aliases ──────────────────────────────────────────────────────
  static const Color success = tertiary;
  static const Color urgent = error;

  // ── Glass Overlay ─────────────────────────────────────────────────────────
  static const Color glassBackground = Color(0x99FFFFFF); // white 60%
  static const Color glassBorder = Color(0x66FFFFFF);      // white 40%
  static const Color glassInnerGlow = Color(0x66FFFFFF);   // white 40%

  // ── Gradient ──────────────────────────────────────────────────────────────
  static const LinearGradient liquidGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    transform: GradientRotation(135 * 3.14159 / 180),
    colors: [primary, primaryContainer],
  );

  // ── Material 3 ColorScheme (Light) ────────────────────────────────────────
  static const ColorScheme lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: primary,
    onPrimary: onPrimary,
    primaryContainer: primaryFixed,
    onPrimaryContainer: onPrimaryFixed,
    secondary: secondary,
    onSecondary: onSecondary,
    secondaryContainer: secondaryContainer,
    onSecondaryContainer: onSecondaryContainer,
    tertiary: tertiary,
    onTertiary: onTertiary,
    tertiaryContainer: tertiaryFixed,
    onTertiaryContainer: onTertiaryFixed,
    error: error,
    onError: onError,
    errorContainer: errorContainer,
    onErrorContainer: onErrorContainer,
    surface: surface,
    onSurface: onSurface,
    onSurfaceVariant: onSurfaceVariant,
    outline: outline,
    outlineVariant: outlineVariant,
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
    inverseSurface: inverseSurface,
    onInverseSurface: inverseOnSurface,
    inversePrimary: inversePrimary,
    surfaceTint: surfaceTint,
  );

  // ── Material 3 ColorScheme (Dark) ─────────────────────────────────────────
  static const ColorScheme darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: primaryFixedDim,
    onPrimary: onPrimaryFixed,
    primaryContainer: onPrimaryFixedVariant,
    onPrimaryContainer: primaryFixed,
    secondary: secondaryFixedDim,
    onSecondary: onSecondaryFixed,
    secondaryContainer: onSecondaryFixedVariant,
    onSecondaryContainer: secondaryFixed,
    tertiary: tertiaryFixedDim,
    onTertiary: onTertiaryFixed,
    tertiaryContainer: onTertiaryFixedVariant,
    onTertiaryContainer: tertiaryFixed,
    error: Color(0xFFFFB4AB),
    onError: Color(0xFF690005),
    errorContainer: Color(0xFF93000A),
    onErrorContainer: Color(0xFFFFDAD6),
    surface: Color(0xFF111416),
    onSurface: Color(0xFFE1E3E5),
    onSurfaceVariant: Color(0xFFC2C6D8),
    outline: Color(0xFF8C8FA0),
    outlineVariant: Color(0xFF424656),
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
    inverseSurface: Color(0xFFE1E3E5),
    onInverseSurface: Color(0xFF2D3133),
    inversePrimary: primary,
    surfaceTint: primaryFixedDim,
  );
}
