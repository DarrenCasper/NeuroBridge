import 'package:flutter/material.dart';
import 'package:neurobridge/core/theme/app_colors.dart';
import 'package:neurobridge/core/theme/app_spacing.dart';
import 'package:neurobridge/core/theme/app_typography.dart';
import 'package:neurobridge/core/widgets/nb_button.dart';

/// A designed empty state: emoji, a plain-language line, and one primary
/// action. Never a bare "No data" — every dead end gets a real screen.
class NbEmptyState extends StatelessWidget {
  const NbEmptyState({
    required this.emoji,
    required this.message,
    super.key,
    this.actionLabel,
    this.onAction,
  });

  final String emoji;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            label: message,
            excludeSemantics: true,
            child: Text(emoji, style: const TextStyle(fontSize: 48)),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            message,
            textAlign: TextAlign.center,
            style: context.type.body.copyWith(color: colors.slate),
          ),
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: AppSpacing.xl),
            NbButton(label: actionLabel!, onPressed: onAction),
          ],
        ],
      ),
    );
  }
}
