import 'package:flutter/material.dart';
import 'package:neurobridge/core/theme/app_colors.dart';
import 'package:neurobridge/core/theme/app_spacing.dart';
import 'package:neurobridge/core/theme/app_typography.dart';
import 'package:neurobridge/features/journal/domain/journal_range.dart';

/// A connected three-way segmented control — visually distinct from the
/// separate filter chips used elsewhere (Kartu Emosi) since this always
/// has exactly one selection and reads as a single control.
class JournalSegmentedFilter extends StatelessWidget {
  const JournalSegmentedFilter({
    required this.value,
    required this.onChanged,
    super.key,
  });

  final JournalRange value;
  final ValueChanged<JournalRange> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: colors.irisWash,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Row(
        children: [
          for (final range in JournalRange.values)
            Expanded(
              child: _Segment(range: range, value: value, onChanged: onChanged),
            ),
        ],
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  const _Segment({
    required this.range,
    required this.value,
    required this.onChanged,
  });

  final JournalRange range;
  final JournalRange value;
  final ValueChanged<JournalRange> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final selected = range == value;

    return Semantics(
      button: true,
      selected: selected,
      label: range.label,
      child: Material(
        color: selected ? colors.paper : Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadius.card - 4),
        child: InkWell(
          onTap: () => onChanged(range),
          borderRadius: BorderRadius.circular(AppRadius.card - 4),
          child: Container(
            constraints: const BoxConstraints(minHeight: 40),
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
            child: Text(
              range.label,
              style: context.type.label.copyWith(
                color: selected ? colors.iris : colors.slate,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
