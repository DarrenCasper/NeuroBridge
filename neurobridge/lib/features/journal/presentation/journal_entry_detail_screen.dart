import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:neurobridge/core/router/routes.dart';
import 'package:neurobridge/core/theme/app_colors.dart';
import 'package:neurobridge/core/theme/app_spacing.dart';
import 'package:neurobridge/core/theme/app_typography.dart';
import 'package:neurobridge/core/utils/date_format.dart';
import 'package:neurobridge/core/widgets/nb_card.dart';
import 'package:neurobridge/core/widgets/nb_chip.dart';
import 'package:neurobridge/core/widgets/nb_empty_state.dart';
import 'package:neurobridge/features/journal/data/journal_providers.dart';
import 'package:neurobridge/features/journal/domain/journal_entry.dart';

/// Read view for a single journal entry, with an edit action that opens
/// the same form used to create entries, prefilled.
class JournalEntryDetailScreen extends ConsumerWidget {
  const JournalEntryDetailScreen({required this.entryId, super.key});

  final String entryId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entryAsync = ref.watch(journalEntryProvider(entryId));
    final entry = entryAsync.value;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Entri jurnal'),
        actions: [
          if (entry != null)
            IconButton(
              icon: const Icon(Icons.edit_outlined),
              tooltip: 'Edit entri',
              onPressed: () {
                unawaited(context.push(Routes.journalNew, extra: entry));
              },
            ),
        ],
      ),
      body: entryAsync.when(
        data: (entry) {
          if (entry == null) {
            return const Center(
              child: NbEmptyState(
                emoji: '🔍',
                message: 'Entri jurnal ini tidak ditemukan.',
              ),
            );
          }
          return _EntryDetailBody(entry: entry);
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Gagal memuat: $error')),
      ),
    );
  }
}

class _EntryDetailBody extends StatelessWidget {
  const _EntryDetailBody({required this.entry});

  final JournalEntry entry;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final type = context.type;
    final kind = entry.kind;

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.screenEdge),
      children: [
        Row(
          children: [
            Semantics(
              label: kind.label,
              excludeSemantics: true,
              child: Container(
                width: 56,
                height: 56,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: kind.wash,
                  shape: BoxShape.circle,
                ),
                child: Text(kind.emoji, style: const TextStyle(fontSize: 28)),
              ),
            ),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    kind.label,
                    style: type.title.copyWith(color: kind.accent),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    AppDateFormat.dateAndTime.format(entry.timestamp),
                    style: type.caption.tabular,
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xxl),
        NbCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Apa yang terjadi', style: type.subtitle),
              const SizedBox(height: AppSpacing.sm),
              Text(entry.description, style: type.body),
              if (entry.contextTags.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.lg),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    for (final tag in entry.contextTags) NbChip(label: tag),
                  ],
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        NbCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Pemicu', style: type.subtitle),
              const SizedBox(height: AppSpacing.sm),
              Text(
                entry.trigger.isEmpty ? 'Tidak dicatat' : entry.trigger,
                style: type.body,
              ),
              const SizedBox(height: AppSpacing.lg),
              Text('Yang sudah dicoba', style: type.subtitle),
              const SizedBox(height: AppSpacing.sm),
              Text(
                entry.whatTried.isEmpty ? 'Tidak dicatat' : entry.whatTried,
                style: type.body,
              ),
              if (entry.effectiveness != null) ...[
                const SizedBox(height: AppSpacing.lg),
                Row(
                  children: [
                    Text(
                      entry.effectiveness!.emoji,
                      style: const TextStyle(fontSize: 20),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Text(entry.effectiveness!.label, style: type.label),
                  ],
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        NbCard(
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: colors.irisWash,
                radius: 18,
                child: Text(
                  entry.authorRole.emoji,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(entry.authorName, style: type.label),
                    Text(
                      'Dicatat oleh ${entry.authorRole.label.toLowerCase()}',
                      style: type.caption,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
