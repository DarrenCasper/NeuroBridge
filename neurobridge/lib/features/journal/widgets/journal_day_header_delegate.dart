import 'package:flutter/material.dart';
import 'package:neurobridge/core/theme/app_colors.dart';
import 'package:neurobridge/core/theme/app_spacing.dart';
import 'package:neurobridge/core/theme/app_typography.dart';
import 'package:neurobridge/core/utils/date_format.dart';

/// Sticky header for a day's entries. The full-date label (e.g. "Rabu, 30
/// Juli 2026") carries both day and month context in one line, so a single
/// pinned header per day satisfies the "sticky month/day headers" grouping
/// without needing fragile nested pinned slivers.
class JournalDayHeaderDelegate extends SliverPersistentHeaderDelegate {
  JournalDayHeaderDelegate({
    required this.day,
    required this.colors,
    required this.type,
  });

  final DateTime day;
  final AppColors colors;
  final AppTypography type;

  static const double _height = 44;

  @override
  double get minExtent => _height;

  @override
  double get maxExtent => _height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      height: _height,
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenEdge),
      decoration: BoxDecoration(
        color: colors.canvas,
        border: Border(bottom: BorderSide(color: colors.hairline)),
      ),
      child: Text(
        AppDateFormat.fullDate.format(day),
        style: type.label.copyWith(
          color: colors.slate,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(covariant JournalDayHeaderDelegate oldDelegate) {
    return oldDelegate.day != day ||
        oldDelegate.colors != colors ||
        oldDelegate.type != type;
  }
}
