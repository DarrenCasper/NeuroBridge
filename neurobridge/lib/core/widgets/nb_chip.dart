import 'package:flutter/material.dart';
import 'package:neurobridge/core/theme/app_colors.dart';
import 'package:neurobridge/core/theme/app_spacing.dart';
import 'package:neurobridge/core/theme/app_typography.dart';

/// Selectable pill used for filters and context tags. Selected state is
/// carried by chrome tokens ([AppColors.irisWash]/[AppColors.iris]) — chips
/// that represent an emotion should pass that emotion's accent/wash instead.
class NbChip extends StatelessWidget {
  const NbChip({
    required this.label,
    super.key,
    this.selected = false,
    this.onTap,
    this.avatar,
    this.selectedColor,
    this.selectedForeground,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final Widget? avatar;
  final Color? selectedColor;
  final Color? selectedForeground;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final background = selected
        ? (selectedColor ?? colors.irisWash)
        : colors.paper;
    final foreground = selected
        ? (selectedForeground ?? colors.iris)
        : colors.slate;
    final borderColor = selected ? Colors.transparent : colors.hairline;

    return Material(
      color: background,
      shape: StadiumBorder(side: BorderSide(color: borderColor)),
      child: InkWell(
        onTap: onTap,
        customBorder: const StadiumBorder(),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.sm,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (avatar != null) ...[
                  avatar!,
                  const SizedBox(width: AppSpacing.sm),
                ],
                Text(
                  label,
                  style: context.type.label.copyWith(color: foreground),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
