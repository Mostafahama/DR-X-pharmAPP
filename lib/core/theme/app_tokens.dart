import 'package:flutter/material.dart';

/// Design Tokens — Liquid Control Tower
@immutable
class AppTokens extends ThemeExtension<AppTokens> {
  const AppTokens({
    required this.radiusSm,
    required this.radiusMd,
    required this.radiusLg,
    required this.radiusXl,
    required this.radiusFull,
    required this.spacingXs,
    required this.spacingSm,
    required this.spacingMd,
    required this.spacingLg,
    required this.spacingXl,
    required this.spacingXxl,
  });

  final double radiusSm;   // 8   — small buttons, inputs
  final double radiusMd;   // 16  — cards, containers
  final double radiusLg;   // 24  — large sections
  final double radiusXl;   // 32  — modals, overlays
  final double radiusFull; // 999 — pills, avatars

  final double spacingXs;  // 4   — micro spacing
  final double spacingSm;  // 8   — related items gap
  final double spacingMd;  // 16  — card padding, content
  final double spacingLg;  // 24  — section gaps
  final double spacingXl;  // 32  — major gaps
  final double spacingXxl; // 48  — safe-area, top/bottom

  /// Default (production) token set
  static const AppTokens standard = AppTokens(
    radiusSm: 8,
    radiusMd: 16,
    radiusLg: 24,
    radiusXl: 32,
    radiusFull: 999,
    spacingXs: 4,
    spacingSm: 8,
    spacingMd: 16,
    spacingLg: 24,
    spacingXl: 32,
    spacingXxl: 48,
  );

  @override
  AppTokens copyWith({
    double? radiusSm,
    double? radiusMd,
    double? radiusLg,
    double? radiusXl,
    double? radiusFull,
    double? spacingXs,
    double? spacingSm,
    double? spacingMd,
    double? spacingLg,
    double? spacingXl,
    double? spacingXxl,
  }) {
    return AppTokens(
      radiusSm: radiusSm ?? this.radiusSm,
      radiusMd: radiusMd ?? this.radiusMd,
      radiusLg: radiusLg ?? this.radiusLg,
      radiusXl: radiusXl ?? this.radiusXl,
      radiusFull: radiusFull ?? this.radiusFull,
      spacingXs: spacingXs ?? this.spacingXs,
      spacingSm: spacingSm ?? this.spacingSm,
      spacingMd: spacingMd ?? this.spacingMd,
      spacingLg: spacingLg ?? this.spacingLg,
      spacingXl: spacingXl ?? this.spacingXl,
      spacingXxl: spacingXxl ?? this.spacingXxl,
    );
  }

  @override
  AppTokens lerp(AppTokens? other, double t) {
    if (other is! AppTokens) return this;
    return AppTokens(
      radiusSm: lerpDouble(radiusSm, other.radiusSm, t)!,
      radiusMd: lerpDouble(radiusMd, other.radiusMd, t)!,
      radiusLg: lerpDouble(radiusLg, other.radiusLg, t)!,
      radiusXl: lerpDouble(radiusXl, other.radiusXl, t)!,
      radiusFull: lerpDouble(radiusFull, other.radiusFull, t)!,
      spacingXs: lerpDouble(spacingXs, other.spacingXs, t)!,
      spacingSm: lerpDouble(spacingSm, other.spacingSm, t)!,
      spacingMd: lerpDouble(spacingMd, other.spacingMd, t)!,
      spacingLg: lerpDouble(spacingLg, other.spacingLg, t)!,
      spacingXl: lerpDouble(spacingXl, other.spacingXl, t)!,
      spacingXxl: lerpDouble(spacingXxl, other.spacingXxl, t)!,
    );
  }

  double? lerpDouble(double a, double b, double t) {
    return a + (b - a) * t;
  }
}

/// Convenient context extension — use `context.tokens`
extension ThemeTokens on BuildContext {
  AppTokens get tokens => Theme.of(this).extension<AppTokens>()!;
}

/// Standard elevation shadow definitions
abstract final class AppShadows {
  /// Level 1 — small cards
  static const List<BoxShadow> level1 = [
    BoxShadow(color: Color(0x0F191C1E), blurRadius: 4, offset: Offset(0, 2)),
  ];

  /// Level 2 — default cards
  static const List<BoxShadow> level2 = [
    BoxShadow(color: Color(0x14191C1E), blurRadius: 8, offset: Offset(0, 4)),
  ];

  /// Level 3 — prominent cards, floating
  static const List<BoxShadow> level3 = [
    BoxShadow(color: Color(0x1E191C1E), blurRadius: 16, offset: Offset(0, 8)),
  ];

  /// Level 4 — modals, overlays
  static const List<BoxShadow> level4 = [
    BoxShadow(color: Color(0x24191C1E), blurRadius: 24, offset: Offset(0, 12)),
  ];

  /// Glass card shadow
  static const List<BoxShadow> glass = [
    BoxShadow(
      color: Color(0x66FFFFFF),
      blurRadius: 0,
      offset: Offset(0, 1),
      blurStyle: BlurStyle.inner,
    ),
    BoxShadow(color: Color(0x0A191C1E), blurRadius: 32, offset: Offset(0, 16)),
  ];

  /// Primary glow — for CTA buttons
  static List<BoxShadow> primaryGlow = [
    BoxShadow(
      color: const Color(0xFF0050CB).withValues(alpha: 0.30),
      blurRadius: 24,
      offset: const Offset(0, 8),
    ),
  ];
}

/// Standard animation durations
abstract final class AppDurations {
  static const Duration micro = Duration(milliseconds: 100);
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 250);
  static const Duration medium = Duration(milliseconds: 350);
  static const Duration slow = Duration(milliseconds: 500);
  static const Duration xSlow = Duration(milliseconds: 700);
}
