import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:neurobridge/core/router/routes.dart';
import 'package:neurobridge/core/theme/app_colors.dart';
import 'package:neurobridge/core/theme/app_spacing.dart';
import 'package:neurobridge/core/theme/app_typography.dart';
import 'package:neurobridge/core/widgets/nb_button.dart';
import 'package:neurobridge/core/widgets/nb_chip.dart';
import 'package:neurobridge/features/child_profile/data/child_profile_providers.dart';
import 'package:neurobridge/features/child_profile/domain/caregiver_role.dart';
import 'package:neurobridge/features/emotion_cards/domain/emotion_card.dart';
import 'package:neurobridge/features/journal/data/journal_providers.dart';
import 'package:neurobridge/features/journal/domain/journal_context_tags.dart';
import 'package:neurobridge/features/journal/domain/journal_entry.dart';
import 'package:posthog_flutter/posthog_flutter.dart';
import 'package:uuid/uuid.dart';

const Uuid _uuid = Uuid();

String emotionCardHeroTag(String cardId) => 'emotion-card-$cardId';

Future<void> showEmotionCardDetailSheet(
  BuildContext context,
  EmotionCard card,
) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (context) => _EmotionCardDetailSheet(card: card),
  );
}

class _EmotionCardDetailSheet extends ConsumerStatefulWidget {
  const _EmotionCardDetailSheet({required this.card});

  final EmotionCard card;

  @override
  ConsumerState<_EmotionCardDetailSheet> createState() =>
      _EmotionCardDetailSheetState();
}

class _EmotionCardDetailSheetState
    extends ConsumerState<_EmotionCardDetailSheet> {
  final _noteController = TextEditingController();
  final Set<String> _selectedTags = {};
  bool _saving = false;

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);

    final childId = ref.read(selectedChildIdProvider);
    final caregivers = await ref.read(caregiversProvider(childId).future);
    final author = caregivers
        .where((c) => c.role == CaregiverRole.orangTua)
        .firstOrNull;

    final note = _noteController.text.trim();
    final entry = JournalEntry(
      id: _uuid.v4(),
      childId: childId,
      kind: widget.card.kind,
      timestamp: DateTime.now(),
      contextTags: _selectedTags.toList(),
      description: note.isEmpty
          ? '${widget.card.label} — dicatat lewat kartu emosi.'
          : note,
      trigger: '',
      whatTried: '',
      authorId: author?.id ?? 'unknown',
      authorName: author?.name ?? 'Kamu',
      authorRole: author?.role ?? CaregiverRole.orangTua,
    );

    await ref.read(journalRepositoryProvider).addEntry(entry);
    ref.invalidate(journalEntriesProvider(childId));
    unawaited(
      Posthog().capture(
        eventName: 'emotion_logged',
        properties: {
          'emotion_kind': entry.kind.name,
          'context_tag_count': entry.contextTags.length,
          'has_note': note.isNotEmpty,
        },
      ),
    );

    if (!mounted) return;
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Emosi berhasil dicatat ke jurnal.')),
    );
    context.go(Routes.home);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final type = context.type;
    final card = widget.card;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenEdge,
            0,
            AppSpacing.screenEdge,
            AppSpacing.xxl,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Column(
                    children: [
                      Hero(
                        tag: emotionCardHeroTag(card.id),
                        child: Text(
                          card.emoji,
                          style: const TextStyle(fontSize: 64),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Semantics(
                        label: card.label,
                        child: Text(
                          card.label,
                          style: type.title.copyWith(
                            color: card.kind.accent,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
                Text('Apa yang sedang terjadi?', style: type.subtitle),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    for (final tag in journalContextTags)
                      NbChip(
                        label: tag,
                        selected: _selectedTags.contains(tag),
                        onTap: () => setState(() {
                          if (!_selectedTags.remove(tag)) {
                            _selectedTags.add(tag);
                          }
                        }),
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                Text('Catatan (opsional)', style: type.subtitle),
                const SizedBox(height: AppSpacing.sm),
                TextField(
                  controller: _noteController,
                  maxLines: 3,
                  style: type.body,
                  decoration: InputDecoration(
                    hintText: 'Ceritakan sedikit lebih detail…',
                    filled: true,
                    fillColor: colors.paper,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppRadius.card),
                      borderSide: BorderSide(color: colors.hairline),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
                NbButton(
                  label: 'Simpan ke jurnal',
                  expand: true,
                  onPressed: _saving ? null : _save,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
