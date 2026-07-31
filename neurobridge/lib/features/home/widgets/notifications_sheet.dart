import 'package:flutter/material.dart';
import 'package:neurobridge/core/theme/app_spacing.dart';
import 'package:neurobridge/core/widgets/nb_empty_state.dart';

Future<void> showNotificationsSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (context) {
      return const SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: AppSpacing.xxxl),
          child: Center(
            child: NbEmptyState(
              emoji: '🔔',
              message: 'Belum ada notifikasi baru.',
            ),
          ),
        ),
      );
    },
  );
}
