import 'package:flutter/material.dart';
import 'package:neurobridge/core/theme/app_colors.dart';
import 'package:neurobridge/core/theme/app_spacing.dart';
import 'package:neurobridge/core/theme/app_typography.dart';

/// Trailing grid tile that opens the custom-card flow. This is an action,
/// not emotion data, so it stays in chrome tokens — never an emotion color.
class AddCardTile extends StatelessWidget {
  const AddCardTile({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Semantics(
      button: true,
      label: 'Tambah kartu',
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.emotionTile),
        child: ExcludeSemantics(
          child: Container(
            constraints: const BoxConstraints(minHeight: 48, minWidth: 48),
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(AppRadius.emotionTile),
              border: Border.all(color: colors.hairline),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.add_rounded, size: 32, color: colors.slate),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Tambah kartu',
                  textAlign: TextAlign.center,
                  style: context.type.label.copyWith(color: colors.slate),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
