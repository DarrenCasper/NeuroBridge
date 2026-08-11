import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:neurobridge/core/router/routes.dart';
import 'package:neurobridge/core/theme/app_colors.dart';
import 'package:neurobridge/core/theme/app_spacing.dart';
import 'package:neurobridge/core/theme/app_typography.dart';
import 'package:neurobridge/core/widgets/nb_empty_state.dart';
import 'package:neurobridge/features/child_profile/data/child_profile_providers.dart';
import 'package:neurobridge/features/journal/data/journal_providers.dart';
import 'package:neurobridge/features/journal/domain/journal_entry.dart';
import 'package:neurobridge/features/journal/domain/journal_range.dart';
import 'package:neurobridge/features/journal/widgets/journal_day_header_delegate.dart';
import 'package:neurobridge/features/journal/widgets/journal_entry_row.dart';
import 'package:neurobridge/features/journal/widgets/journal_segmented_filter.dart';

class JournalScreen extends ConsumerStatefulWidget {
  const JournalScreen({super.key});

  @override
  ConsumerState<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends ConsumerState<JournalScreen> {
  final _searchController = TextEditingController();
  JournalRange _range = JournalRange.today;
  String _search = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearSearch() {
    setState(() {
      _search = '';
      _searchController.clear();
    });
  }

  void _openNewEntry(String childId) {
    unawaited(context.push(Routes.journalNew));
  }

  void _openEntry(JournalEntry entry) {
    unawaited(
      context.push(Routes.journalDetail.replaceFirst(':id', entry.id)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final childId = ref.watch(selectedChildIdProvider);
    final entriesAsync = ref.watch(journalEntriesProvider(childId));

    return Scaffold(
      appBar: AppBar(title: const Text('Jurnal')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openNewEntry(childId),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Entri baru'),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenEdge,
                AppSpacing.lg,
                AppSpacing.screenEdge,
                AppSpacing.md,
              ),
              child: JournalSegmentedFilter(
                value: _range,
                onChanged: (range) => setState(() => _range = range),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenEdge,
                0,
                AppSpacing.screenEdge,
                AppSpacing.md,
              ),
              child: TextField(
                controller: _searchController,
                onChanged: (value) => setState(() => _search = value),
                style: context.type.body,
                decoration: InputDecoration(
                  hintText: 'Cari di jurnal',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: _search.isEmpty
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.close_rounded),
                          onPressed: _clearSearch,
                        ),
                  filled: true,
                  fillColor: colors.paper,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.card),
                    borderSide: BorderSide(color: colors.hairline),
                  ),
                ),
              ),
            ),
            Expanded(
              child: entriesAsync.when(
                data: (entries) => _JournalList(
                  entries: entries,
                  range: _range,
                  search: _search,
                  onEntryTap: _openEntry,
                  onClearSearch: _clearSearch,
                  onWriteFirst: () => _openNewEntry(childId),
                ),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, stack) =>
                    Center(child: Text('Gagal memuat: $error')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _JournalList extends StatelessWidget {
  const _JournalList({
    required this.entries,
    required this.range,
    required this.search,
    required this.onEntryTap,
    required this.onClearSearch,
    required this.onWriteFirst,
  });

  final List<JournalEntry> entries;
  final JournalRange range;
  final String search;
  final ValueChanged<JournalEntry> onEntryTap;
  final VoidCallback onClearSearch;
  final VoidCallback onWriteFirst;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final query = search.trim().toLowerCase();

    final filtered = entries.where((e) {
      final inRange = range.includes(e.timestamp, now);
      final matchesSearch =
          query.isEmpty || e.description.toLowerCase().contains(query);
      return inRange && matchesSearch;
    }).toList();

    if (filtered.isEmpty) {
      if (query.isNotEmpty) {
        return Center(
          child: NbEmptyState(
            emoji: '🔍',
            message: "Tidak ada yang cocok dengan '$search'",
            actionLabel: 'Hapus filter',
            onAction: onClearSearch,
          ),
        );
      }
      return Center(
        child: NbEmptyState(
          emoji: '📔',
          message: 'Belum ada catatan ${range.label.toLowerCase()}.',
          actionLabel: 'Tulis entri pertama',
          onAction: onWriteFirst,
        ),
      );
    }

    final groups = <DateTime, List<JournalEntry>>{};
    for (final entry in filtered) {
      final ts = entry.timestamp;
      final day = DateTime(ts.year, ts.month, ts.day);
      groups.putIfAbsent(day, () => []).add(entry);
    }
    final days = groups.keys.toList();

    // Precomputed up front (not inside the lazy builder below, which may be
    // invoked out of order or more than once per item) so each entry's
    // stagger position is stable regardless of scroll/rebuild timing.
    final flatIndexById = <String, int>{
      for (var i = 0; i < filtered.length; i++) filtered[i].id: i,
    };

    return CustomScrollView(
      slivers: [
        for (final day in days) ...[
          SliverPersistentHeader(
            pinned: true,
            delegate: JournalDayHeaderDelegate(
              day: day,
              colors: context.colors,
              type: context.type,
            ),
          ),
          SliverList.builder(
            itemCount: groups[day]!.length,
            itemBuilder: (context, i) {
              final entry = groups[day]![i];
              return JournalEntryRow(
                key: ValueKey(entry.id),
                entry: entry,
                index: flatIndexById[entry.id]!,
                onTap: () => onEntryTap(entry),
              );
            },
          ),
        ],
        const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.huge)),
      ],
    );
  }
}
