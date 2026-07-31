import 'package:flutter/material.dart';
import 'package:neurobridge/core/theme/app_colors.dart';
import 'package:neurobridge/core/theme/app_spacing.dart';
import 'package:neurobridge/core/theme/app_typography.dart';

/// Placeholder for Mode Tenang — built out in a later phase. Reachable from
/// every tab via the center-docked FAB.
class CalmModeScreen extends StatelessWidget {
  const CalmModeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Scaffold(
      appBar: AppBar(title: const Text('Mode tenang')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.screenEdge),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('🌿', style: TextStyle(fontSize: 48)),
              const SizedBox(height: AppSpacing.lg),
              Text('Mode tenang', style: context.type.title),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Layar ini dibangun pada fase berikutnya.',
                textAlign: TextAlign.center,
                style: context.type.body.copyWith(color: colors.slate),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
