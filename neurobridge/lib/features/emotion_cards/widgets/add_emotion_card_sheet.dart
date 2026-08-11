import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:neurobridge/core/theme/app_colors.dart';
import 'package:neurobridge/core/theme/app_spacing.dart';
import 'package:neurobridge/core/theme/app_typography.dart';
import 'package:neurobridge/core/widgets/nb_button.dart';
import 'package:neurobridge/features/emotion_cards/data/emotion_card_providers.dart';
import 'package:neurobridge/features/emotion_cards/domain/emotion_card.dart';
import 'package:neurobridge/features/emotion_cards/widgets/emoji_picker_grid.dart';
import 'package:posthog_flutter/posthog_flutter.dart';
import 'package:uuid/uuid.dart';

const Uuid _uuid = Uuid();

Future<void> showAddEmotionCardSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (context) => const _AddEmotionCardSheet(),
  );
}

class _AddEmotionCardSheet extends ConsumerStatefulWidget {
  const _AddEmotionCardSheet();

  @override
  ConsumerState<_AddEmotionCardSheet> createState() =>
      _AddEmotionCardSheetState();
}

class _AddEmotionCardSheetState extends ConsumerState<_AddEmotionCardSheet> {
  final _nameController = TextEditingController();
  String? _emoji;
  EmotionKind? _kind;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  bool get _canSave =>
      _emoji != null && _kind != null && _nameController.text.trim().isNotEmpty;

  Future<void> _save() async {
    final card = EmotionCard(
      id: _uuid.v4(),
      kind: _kind!,
      emoji: _emoji!,
      label: _nameController.text.trim(),
      isCustom: true,
    );
    await ref.read(emotionCardRepositoryProvider).addCard(card);
    ref.invalidate(emotionCardsProvider);
    unawaited(
      Posthog().capture(
        eventName: 'emotion_card_created',
        properties: {'emotion_kind': card.kind.name},
      ),
    );
    if (!mounted) return;
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Kartu "${card.label}" ditambahkan.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final type = context.type;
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
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Tambah kartu emosi', style: type.title),
                const SizedBox(height: AppSpacing.lg),
                Text('Pilih emoji', style: type.subtitle),
                const SizedBox(height: AppSpacing.sm),
                EmojiPickerGrid(
                  selected: _emoji,
                  onSelected: (emoji) => setState(() => _emoji = emoji),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text('Nama kartu', style: type.subtitle),
                const SizedBox(height: AppSpacing.sm),
                TextField(
                  controller: _nameController,
                  onChanged: (_) => setState(() {}),
                  style: type.body,
                  decoration: InputDecoration(
                    hintText: 'Misalnya: Malu, Bosan, Bangga',
                    filled: true,
                    fillColor: colors.paper,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppRadius.card),
                      borderSide: BorderSide(color: colors.hairline),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text('Pilih warna', style: type.subtitle),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  children: [
                    for (final kind in EmotionKind.values)
                      Padding(
                        padding: const EdgeInsets.only(right: AppSpacing.sm),
                        child: _AccentSwatch(
                          kind: kind,
                          selected: kind == _kind,
                          onTap: () => setState(() => _kind = kind),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xxl),
                NbButton(
                  label: 'Simpan',
                  expand: true,
                  onPressed: _canSave ? _save : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AccentSwatch extends StatelessWidget {
  const _AccentSwatch({
    required this.kind,
    required this.selected,
    required this.onTap,
  });

  final EmotionKind kind;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: kind.label,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: ExcludeSemantics(
          child: Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: kind.accent,
              shape: BoxShape.circle,
              border: selected
                  ? Border.all(color: context.colors.ink, width: 2)
                  : null,
            ),
            child: selected
                ? const Icon(Icons.check_rounded, color: Colors.white)
                : null,
          ),
        ),
      ),
    );
  }
}
