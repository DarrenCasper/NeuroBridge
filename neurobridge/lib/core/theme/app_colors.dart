import 'package:flutter/material.dart';

/// Emotions the child can log. Each kind carries its own label, emoji,
/// accent, and wash so every widget that renders an emotion — card, chart
/// bar, journal row, ribbon capsule — reads from one source of truth.
enum EmotionKind {
  senang(
    label: 'Senang',
    emoji: '😊',
    accent: Color(0xFFE8A33D),
    wash: Color(0xFFFDF3E3),
  ),
  tenang(
    label: 'Tenang',
    emoji: '😌',
    accent: Color(0xFF3E9E8F),
    wash: Color(0xFFE8F4F1),
  ),
  sedih(
    label: 'Sedih',
    emoji: '😢',
    accent: Color(0xFF4A7FC1),
    wash: Color(0xFFEAF1F9),
  ),
  cemas(
    label: 'Cemas',
    emoji: '😰',
    accent: Color(0xFF9B5F9E),
    wash: Color(0xFFF6ECF6),
  ),
  marah(
    label: 'Marah',
    emoji: '😠',
    accent: Color(0xFFC9524B),
    wash: Color(0xFFFBECEB),
  ),
  lelah(
    label: 'Lelah',
    emoji: '😴',
    accent: Color(0xFF7A8598),
    wash: Color(0xFFF0F2F5),
  )
  ;

  const EmotionKind({
    required this.label,
    required this.emoji,
    required this.accent,
    required this.wash,
  });

  final String label;
  final String emoji;
  final Color accent;
  final Color wash;
}

/// Chrome color tokens. Chrome recedes and carries no emotional meaning —
/// only [EmotionKind] colors are allowed to be expressive.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.canvas,
    required this.paper,
    required this.irisWash,
    required this.iris,
    required this.irisDeep,
    required this.ink,
    required this.slate,
    required this.hairline,
  });

  const AppColors.light()
    : canvas = const Color(0xFFF7F5FC),
      paper = const Color(0xFFFFFFFF),
      irisWash = const Color(0xFFEFEBFC),
      iris = const Color(0xFF5B3FBF),
      irisDeep = const Color(0xFF3B2782),
      ink = const Color(0xFF191627),
      slate = const Color(0xFF6B6683),
      hairline = const Color(0xFFE6E2F2);

  final Color canvas;
  final Color paper;
  final Color irisWash;
  final Color iris;
  final Color irisDeep;
  final Color ink;
  final Color slate;
  final Color hairline;

  @override
  AppColors copyWith({
    Color? canvas,
    Color? paper,
    Color? irisWash,
    Color? iris,
    Color? irisDeep,
    Color? ink,
    Color? slate,
    Color? hairline,
  }) {
    return AppColors(
      canvas: canvas ?? this.canvas,
      paper: paper ?? this.paper,
      irisWash: irisWash ?? this.irisWash,
      iris: iris ?? this.iris,
      irisDeep: irisDeep ?? this.irisDeep,
      ink: ink ?? this.ink,
      slate: slate ?? this.slate,
      hairline: hairline ?? this.hairline,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      canvas: Color.lerp(canvas, other.canvas, t)!,
      paper: Color.lerp(paper, other.paper, t)!,
      irisWash: Color.lerp(irisWash, other.irisWash, t)!,
      iris: Color.lerp(iris, other.iris, t)!,
      irisDeep: Color.lerp(irisDeep, other.irisDeep, t)!,
      ink: Color.lerp(ink, other.ink, t)!,
      slate: Color.lerp(slate, other.slate, t)!,
      hairline: Color.lerp(hairline, other.hairline, t)!,
    );
  }
}

extension AppColorsContext on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}
