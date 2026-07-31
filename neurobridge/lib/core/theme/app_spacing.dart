/// 4pt spacing scale. No magic numbers outside this file.
abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
  static const double huge = 48;

  /// Screen edge padding.
  static const double screenEdge = xl;

  /// Vertical rhythm between sections.
  static const double sectionGap = xxl;
}

/// Corner radii used across surfaces.
abstract final class AppRadius {
  static const double card = 12;
  static const double sheet = 16;
  static const double emotionTile = 20;
}
