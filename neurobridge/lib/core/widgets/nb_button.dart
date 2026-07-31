import 'package:flutter/material.dart';
import 'package:neurobridge/core/theme/app_colors.dart';
import 'package:neurobridge/core/theme/app_spacing.dart';
import 'package:neurobridge/core/theme/app_typography.dart';

enum NbButtonVariant { primary, secondary }

/// Primary and secondary call-to-action button. Enforces the 48×48 minimum
/// touch target and shows a visible focus ring for keyboard/switch-control
/// navigation.
class NbButton extends StatelessWidget {
  const NbButton({
    required this.label,
    super.key,
    this.onPressed,
    this.variant = NbButtonVariant.primary,
    this.icon,
    this.expand = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final NbButtonVariant variant;
  final IconData? icon;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final labelStyle = context.type.label;
    final isPrimary = variant == NbButtonVariant.primary;
    final enabled = onPressed != null;

    final Color foreground;
    final Color background;
    if (!enabled) {
      foreground = colors.slate;
      background = colors.irisWash;
    } else if (isPrimary) {
      foreground = colors.paper;
      background = colors.iris;
    } else {
      foreground = colors.iris;
      background = colors.irisWash;
    }

    final button = Material(
      color: background,
      shape: const StadiumBorder(),
      child: InkWell(
        onTap: onPressed,
        customBorder: const StadiumBorder(),
        focusColor: colors.iris.withValues(alpha: 0.2),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48, minWidth: 48),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.xl,
              vertical: AppSpacing.md,
            ),
            child: Row(
              mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) ...[
                  Icon(icon, size: 18, color: foreground),
                  const SizedBox(width: AppSpacing.sm),
                ],
                Flexible(
                  child: Text(
                    label,
                    style: labelStyle.copyWith(color: foreground),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    return expand ? SizedBox(width: double.infinity, child: button) : button;
  }
}
