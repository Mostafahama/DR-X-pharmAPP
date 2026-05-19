import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Bilingual typography: Cairo (Arabic & English)
abstract final class AppTypography {
  // ── Text Theme (Material 3) ───────────────────────────────────────────────
  static TextTheme get textTheme => TextTheme(
    // Display — never used in this app (reserved)
    displayLarge: GoogleFonts.cairo(
      fontSize: 57,
      fontWeight: FontWeight.w400,
      letterSpacing: -0.25,
    ),

    // Screen titles — "Pending Requests", "Activity Log"
    headlineLarge: GoogleFonts.cairo(
      fontSize: 28,
      fontWeight: FontWeight.w800,
      letterSpacing: -0.02 * 28,
    ),
    headlineMedium: GoogleFonts.cairo(
      fontSize: 22,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.02 * 22,
    ),
    headlineSmall: GoogleFonts.cairo(
      fontSize: 18,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.01 * 18,
    ),

    // Card headers, section titles
    titleLarge: GoogleFonts.cairo(
      fontSize: 16,
      fontWeight: FontWeight.w700,
    ),
    titleMedium: GoogleFonts.cairo(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.1,
    ),
    titleSmall: GoogleFonts.cairo(
      fontSize: 12,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.1,
    ),

    // Body text — prescriptions, descriptions
    bodyLarge: GoogleFonts.cairo(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      height: 1.5,
    ),
    bodyMedium: GoogleFonts.cairo(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      height: 1.5,
    ),
    bodySmall: GoogleFonts.cairo(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      height: 1.5,
    ),

    // Labels — buttons, tags, metadata (uppercase in CTAs)
    labelLarge: GoogleFonts.cairo(
      fontSize: 14,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.1,
    ),
    labelMedium: GoogleFonts.cairo(
      fontSize: 12,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.5,
    ),
    labelSmall: GoogleFonts.cairo(
      fontSize: 10,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.8,
    ),
  );

  // ── Specialized Styles ────────────────────────────────────────────────────

  /// Control tower micro-label: 10px, bold, uppercase, wide tracking
  static TextStyle get controlLabel => GoogleFonts.cairo(
    fontSize: 10,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.2,
    height: 1.2,
  );

  /// Prescription / order IDs
  static TextStyle get codeStyle => GoogleFonts.cairo(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
    fontFeatures: const [FontFeature.tabularFigures()],
  );

  /// Large metric display — at-a-glance numbers
  static TextStyle get metricDisplay => GoogleFonts.cairo(
    fontSize: 32,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.02 * 32,
    height: 1.1,
  );

  /// Timer countdown
  static TextStyle get timerStyle => GoogleFonts.cairo(
    fontSize: 48,
    fontWeight: FontWeight.w900,
    letterSpacing: -0.04 * 48,
    height: 1.1,
    fontFeatures: const [FontFeature.tabularFigures()],
  );
}
