import 'package:flutter/material.dart';
import 'package:neurobridge/core/theme/app_colors.dart';
import 'package:neurobridge/core/theme/app_typography.dart';

/// Section title with an optional trailing action, e.g. "Lihat semua".
class NbSectionHeader extends StatelessWidget {
  const NbSectionHeader({
    required this.title,
    super.key,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            title,
            style: context.type.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (actionLabel != null && onAction != null)
          TextButton(
            onPressed: onAction,
            style: TextButton.styleFrom(
              minimumSize: const Size(48, 48),
              foregroundColor: colors.iris,
            ),
            child: Text(actionLabel!, style: context.type.label),
          ),
      ],
    );
  }
}
