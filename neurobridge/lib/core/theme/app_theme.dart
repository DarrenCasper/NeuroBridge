import 'package:flutter/material.dart';
import 'package:neurobridge/core/theme/app_colors.dart';
import 'package:neurobridge/core/theme/app_spacing.dart';
import 'package:neurobridge/core/theme/app_typography.dart';

/// Builds the single light theme NeuroBridge ships with. The chrome is an
/// adult tool: it recedes. Only emotion data is allowed to be colorful.
ThemeData buildAppTheme() {
  const colors = AppColors.light();
  final typography = AppTypography.standard(
    primary: colors.ink,
    secondary: colors.slate,
  );

  return ThemeData(
    scaffoldBackgroundColor: colors.canvas,
    colorScheme: ColorScheme.fromSeed(
      seedColor: colors.iris,
      primary: colors.iris,
      onPrimary: colors.paper,
      surface: colors.paper,
      onSurface: colors.ink,
    ),
    extensions: [colors, typography],
    fontFamily: 'Plus Jakarta Sans',
    textTheme: TextTheme(
      displayLarge: typography.display,
      titleLarge: typography.title,
      titleMedium: typography.subtitle,
      bodyMedium: typography.body,
      labelLarge: typography.label,
      bodySmall: typography.caption,
    ),
    dividerColor: colors.hairline,
    cardTheme: CardThemeData(
      color: colors.paper,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.card),
        side: BorderSide(color: colors.hairline),
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: colors.canvas,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      foregroundColor: colors.ink,
      titleTextStyle: typography.title,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: colors.iris,
      foregroundColor: colors.paper,
      elevation: 4,
    ),
    focusColor: colors.iris,
    splashFactory: InkRipple.splashFactory,
  );
}
