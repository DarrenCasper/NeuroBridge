import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:neurobridge/core/theme/app_colors.dart';
import 'package:neurobridge/core/theme/app_spacing.dart';
import 'package:neurobridge/core/theme/app_typography.dart';
import 'package:neurobridge/features/child_profile/data/child_profile_providers.dart';
import 'package:neurobridge/features/journal/data/journal_providers.dart';

/// Placeholder for Jurnal Harian — built out in a later phase. For now it
/// proves the seed data pipeline works end to end.
class JournalScreen extends ConsumerWidget {
  const JournalScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final childId = ref.watch(selectedChildIdProvider);
    final entriesAsync = ref.watch(journalEntriesProvider(childId));

    return Scaffold(
      appBar: AppBar(title: const Text('Jurnal')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.screenEdge),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('📔', style: TextStyle(fontSize: 48)),
              const SizedBox(height: AppSpacing.lg),
              Text('Jurnal', style: context.type.title),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Layar ini dibangun pada fase berikutnya.',
                textAlign: TextAlign.center,
                style: context.type.body.copyWith(color: colors.slate),
              ),
              const SizedBox(height: AppSpacing.xxl),
              entriesAsync.when(
                data: (entries) => Text(
                  '${entries.length} entri jurnal untuk anak terpilih',
                  style: context.type.label.copyWith(color: colors.iris),
                ),
                loading: () => const CircularProgressIndicator(),
                error: (error, stack) => Text('Gagal memuat: $error'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
