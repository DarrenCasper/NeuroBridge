import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:neurobridge/core/theme/app_colors.dart';
import 'package:neurobridge/core/theme/app_spacing.dart';
import 'package:neurobridge/core/theme/app_typography.dart';
import 'package:neurobridge/core/widgets/nb_chip.dart';
import 'package:neurobridge/core/widgets/nb_emotion_tile.dart';
import 'package:neurobridge/core/widgets/nb_empty_state.dart';
import 'package:neurobridge/features/emotion_cards/data/emotion_card_providers.dart';
import 'package:neurobridge/features/emotion_cards/domain/emotion_card.dart';
import 'package:neurobridge/features/emotion_cards/widgets/add_card_tile.dart';
import 'package:neurobridge/features/emotion_cards/widgets/add_emotion_card_sheet.dart';
import 'package:neurobridge/features/emotion_cards/widgets/emotion_card_detail_sheet.dart';

/// Display order for the filter chips, per spec: Semua first, then the six
/// emotions in this exact order (not the enum's declaration order).
const List<EmotionKind?> _filterOrder = [
  null,
  EmotionKind.senang,
  EmotionKind.sedih,
  EmotionKind.marah,
  EmotionKind.cemas,
  EmotionKind.tenang,
  EmotionKind.lelah,
];

class EmotionCardsScreen extends ConsumerStatefulWidget {
  const EmotionCardsScreen({super.key});

  @override
  ConsumerState<EmotionCardsScreen> createState() => _EmotionCardsScreenState();
}

class _EmotionCardsScreenState extends ConsumerState<EmotionCardsScreen> {
  final _searchController = TextEditingController();
  EmotionKind? _filter;
  String _search = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearFilters() {
    setState(() {
      _search = '';
      _filter = null;
      _searchController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final cardsAsync = ref.watch(emotionCardsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Kartu Emosi')),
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
              child: TextField(
                controller: _searchController,
                onChanged: (value) => setState(() => _search = value),
                style: context.type.body,
                decoration: InputDecoration(
                  hintText: 'Cari kartu emosi',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: _search.isEmpty
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.close_rounded),
                          onPressed: _clearFilters,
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
            SizedBox(
              height: 48,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenEdge,
                ),
                itemCount: _filterOrder.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(width: AppSpacing.sm),
                itemBuilder: (context, index) {
                  final kind = _filterOrder[index];
                  return NbChip(
                    label: kind?.label ?? 'Semua',
                    selected: _filter == kind,
                    onTap: () => setState(() => _filter = kind),
                  );
                },
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Expanded(
              child: cardsAsync.when(
                data: (cards) => _CardsGrid(
                  cards: cards,
                  search: _search,
                  filter: _filter,
                  onClearFilters: _clearFilters,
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

class _CardsGrid extends StatelessWidget {
  const _CardsGrid({
    required this.cards,
    required this.search,
    required this.filter,
    required this.onClearFilters,
  });

  final List<EmotionCard> cards;
  final String search;
  final EmotionKind? filter;
  final VoidCallback onClearFilters;

  @override
  Widget build(BuildContext context) {
    final query = search.trim().toLowerCase();
    final filtered = cards.where((card) {
      final matchesFilter = filter == null || card.kind == filter;
      final matchesSearch =
          query.isEmpty || card.label.toLowerCase().contains(query);
      return matchesFilter && matchesSearch;
    }).toList();

    if (filtered.isEmpty) {
      return Center(
        child: NbEmptyState(
          emoji: '🔍',
          message: "Tidak ada yang cocok dengan '$search'",
          actionLabel: 'Hapus filter',
          onAction: onClearFilters,
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenEdge,
        0,
        AppSpacing.screenEdge,
        AppSpacing.huge,
      ),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: AppSpacing.md,
        crossAxisSpacing: AppSpacing.md,
        childAspectRatio: 0.95,
      ),
      itemCount: filtered.length + 1,
      itemBuilder: (context, index) {
        if (index == filtered.length) {
          return AddCardTile(
            onTap: () => showAddEmotionCardSheet(context),
          );
        }
        final card = filtered[index];
        return NbEmotionTile(
          emoji: card.emoji,
          label: card.label,
          accent: card.kind.accent,
          wash: card.kind.wash,
          heroTag: emotionCardHeroTag(card.id),
          onTap: () => showEmotionCardDetailSheet(context, card),
        );
      },
    );
  }
}
