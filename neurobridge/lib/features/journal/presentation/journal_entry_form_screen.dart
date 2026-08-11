import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:neurobridge/core/theme/app_colors.dart';
import 'package:neurobridge/core/theme/app_spacing.dart';
import 'package:neurobridge/core/theme/app_typography.dart';
import 'package:neurobridge/core/widgets/nb_button.dart';
import 'package:neurobridge/core/widgets/nb_chip.dart';
import 'package:neurobridge/features/calm_mode/domain/effectiveness_rating.dart';
import 'package:neurobridge/features/child_profile/data/child_profile_providers.dart';
import 'package:neurobridge/features/child_profile/domain/caregiver_role.dart';
import 'package:neurobridge/features/journal/data/journal_providers.dart';
import 'package:neurobridge/features/journal/domain/journal_context_tags.dart';
import 'package:neurobridge/features/journal/domain/journal_entry.dart';
import 'package:posthog_flutter/posthog_flutter.dart';
import 'package:uuid/uuid.dart';

const Uuid _uuid = Uuid();

/// Full-screen form for both creating and editing a journal entry. Editing
/// passes the existing entry in via [existingEntry]; creating leaves it
/// null.
class JournalEntryFormScreen extends ConsumerStatefulWidget {
  const JournalEntryFormScreen({this.existingEntry, super.key});

  final JournalEntry? existingEntry;

  @override
  ConsumerState<JournalEntryFormScreen> createState() =>
      _JournalEntryFormScreenState();
}

class _JournalEntryFormScreenState
    extends ConsumerState<JournalEntryFormScreen> {
  late final _descriptionController = TextEditingController(
    text: widget.existingEntry?.description ?? '',
  );
  late final _triggerController = TextEditingController(
    text: widget.existingEntry?.trigger ?? '',
  );
  late final _whatTriedController = TextEditingController(
    text: widget.existingEntry?.whatTried ?? '',
  );

  late EmotionKind? _kind = widget.existingEntry?.kind;
  late TimeOfDay _time = widget.existingEntry == null
      ? TimeOfDay.fromDateTime(DateTime.now())
      : TimeOfDay.fromDateTime(widget.existingEntry!.timestamp);
  late final Set<String> _selectedTags = {
    ...?widget.existingEntry?.contextTags,
  };
  late EffectivenessRating? _effectiveness =
      widget.existingEntry?.effectiveness;
  late bool _hasPhoto = widget.existingEntry?.hasPhoto ?? false;
  bool _saving = false;
  bool _showValidation = false;

  bool get _isEditing => widget.existingEntry != null;

  @override
  void dispose() {
    _descriptionController.dispose();
    _triggerController.dispose();
    _whatTriedController.dispose();
    super.dispose();
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(context: context, initialTime: _time);
    if (picked != null) setState(() => _time = picked);
  }

  Future<void> _save() async {
    if (_kind == null || _descriptionController.text.trim().isEmpty) {
      setState(() => _showValidation = true);
      return;
    }

    setState(() => _saving = true);
    final childId = ref.read(selectedChildIdProvider);
    final now = DateTime.now();
    final timestamp = widget.existingEntry?.timestamp ?? now;
    final combined = DateTime(
      timestamp.year,
      timestamp.month,
      timestamp.day,
      _time.hour,
      _time.minute,
    );

    JournalEntry entry;
    if (_isEditing) {
      entry = widget.existingEntry!.copyWith(
        kind: _kind!,
        timestamp: combined,
        contextTags: _selectedTags.toList(),
        description: _descriptionController.text.trim(),
        trigger: _triggerController.text.trim(),
        whatTried: _whatTriedController.text.trim(),
        effectiveness: _effectiveness,
        hasPhoto: _hasPhoto,
      );
      await ref.read(journalRepositoryProvider).updateEntry(entry);
      ref.invalidate(journalEntryProvider(entry.id));
    } else {
      final caregivers = await ref.read(caregiversProvider(childId).future);
      final author = caregivers
          .where((c) => c.role == CaregiverRole.orangTua)
          .firstOrNull;
      entry = JournalEntry(
        id: _uuid.v4(),
        childId: childId,
        kind: _kind!,
        timestamp: combined,
        contextTags: _selectedTags.toList(),
        description: _descriptionController.text.trim(),
        trigger: _triggerController.text.trim(),
        whatTried: _whatTriedController.text.trim(),
        authorId: author?.id ?? 'unknown',
        authorName: author?.name ?? 'Kamu',
        authorRole: author?.role ?? CaregiverRole.orangTua,
        effectiveness: _effectiveness,
        hasPhoto: _hasPhoto,
      );
      await ref.read(journalRepositoryProvider).addEntry(entry);
    }
    ref.invalidate(journalEntriesProvider(childId));
    unawaited(
      Posthog().capture(
        eventName: 'journal_entry_saved',
        properties: {
          'entry_action': _isEditing ? 'updated' : 'created',
          'emotion_kind': entry.kind.name,
          'context_tag_count': entry.contextTags.length,
          'has_trigger': entry.trigger.isNotEmpty,
          'has_strategy': entry.whatTried.isNotEmpty,
          'has_effectiveness_rating': entry.effectiveness != null,
          'has_photo': entry.hasPhoto,
        },
      ),
    );

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isEditing ? 'Entri diperbarui.' : 'Entri disimpan.'),
      ),
    );
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final type = context.type;

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit entri' : 'Entri baru'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenEdge,
            AppSpacing.lg,
            AppSpacing.screenEdge,
            AppSpacing.huge,
          ),
          children: [
            Text('Emosi', style: type.subtitle),
            const SizedBox(height: AppSpacing.sm),
            SizedBox(
              height: 44,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: EmotionKind.values.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(width: AppSpacing.sm),
                itemBuilder: (context, i) {
                  final kind = EmotionKind.values[i];
                  return NbChip(
                    label: kind.label,
                    avatar: Text(
                      kind.emoji,
                      style: const TextStyle(fontSize: 14),
                    ),
                    selected: _kind == kind,
                    selectedColor: kind.wash,
                    selectedForeground: kind.accent,
                    onTap: () => setState(() => _kind = kind),
                  );
                },
              ),
            ),
            if (_showValidation && _kind == null)
              const _ValidationText(text: 'Pilih emosi terlebih dahulu.'),
            const SizedBox(height: AppSpacing.lg),
            Text('Waktu', style: type.subtitle),
            const SizedBox(height: AppSpacing.sm),
            InkWell(
              onTap: _pickTime,
              borderRadius: BorderRadius.circular(AppRadius.card),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                  vertical: AppSpacing.md,
                ),
                decoration: BoxDecoration(
                  color: colors.paper,
                  borderRadius: BorderRadius.circular(AppRadius.card),
                  border: Border.all(color: colors.hairline),
                ),
                child: Row(
                  children: [
                    Icon(Icons.schedule_rounded, color: colors.slate),
                    const SizedBox(width: AppSpacing.sm),
                    Text(_time.format(context), style: type.body),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('Konteks', style: type.subtitle),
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
            Text('Deskripsi', style: type.subtitle),
            const SizedBox(height: AppSpacing.sm),
            _FormField(
              controller: _descriptionController,
              hintText: 'Apa yang terjadi?',
              maxLines: 3,
            ),
            if (_showValidation && _descriptionController.text.trim().isEmpty)
              const _ValidationText(text: 'Deskripsi tidak boleh kosong.'),
            const SizedBox(height: AppSpacing.lg),
            Text('Pemicu', style: type.subtitle),
            const SizedBox(height: AppSpacing.sm),
            _FormField(
              controller: _triggerController,
              hintText: 'Apa yang memicu emosi ini? (opsional)',
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('Yang sudah dicoba', style: type.subtitle),
            const SizedBox(height: AppSpacing.sm),
            _FormField(
              controller: _whatTriedController,
              hintText: 'Apa yang sudah dicoba? (opsional)',
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('Seberapa membantu?', style: type.subtitle),
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                for (final rating in EffectivenessRating.values) ...[
                  Expanded(
                    child: _EffectivenessOption(
                      rating: rating,
                      selected: _effectiveness == rating,
                      onTap: () => setState(() {
                        _effectiveness = _effectiveness == rating
                            ? null
                            : rating;
                      }),
                    ),
                  ),
                  if (rating != EffectivenessRating.values.last)
                    const SizedBox(width: AppSpacing.sm),
                ],
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('Foto (opsional)', style: type.subtitle),
            const SizedBox(height: AppSpacing.sm),
            _PhotoPlaceholder(
              added: _hasPhoto,
              onTap: () => setState(() => _hasPhoto = !_hasPhoto),
            ),
            const SizedBox(height: AppSpacing.xxl),
            NbButton(
              label: _isEditing ? 'Simpan perubahan' : 'Simpan entri',
              expand: true,
              onPressed: _saving ? null : _save,
            ),
          ],
        ),
      ),
    );
  }
}

class _FormField extends StatelessWidget {
  const _FormField({
    required this.controller,
    required this.hintText,
    this.maxLines = 1,
  });

  final TextEditingController controller;
  final String hintText;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return TextField(
      controller: controller,
      maxLines: maxLines,
      style: context.type.body,
      decoration: InputDecoration(
        hintText: hintText,
        filled: true,
        fillColor: colors.paper,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.card),
          borderSide: BorderSide(color: colors.hairline),
        ),
      ),
    );
  }
}

class _ValidationText extends StatelessWidget {
  const _ValidationText({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.xs),
      child: Text(
        text,
        style: context.type.caption.copyWith(
          color: EmotionKind.marah.accent,
        ),
      ),
    );
  }
}

class _EffectivenessOption extends StatelessWidget {
  const _EffectivenessOption({
    required this.rating,
    required this.selected,
    required this.onTap,
  });

  final EffectivenessRating rating;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      button: true,
      selected: selected,
      label: rating.label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.card),
        child: ExcludeSemantics(
          child: Container(
            constraints: const BoxConstraints(minHeight: 64),
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
            decoration: BoxDecoration(
              color: selected ? colors.irisWash : colors.paper,
              borderRadius: BorderRadius.circular(AppRadius.card),
              border: Border.all(
                color: selected ? colors.iris : colors.hairline,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(rating.emoji, style: const TextStyle(fontSize: 22)),
                const SizedBox(height: 4),
                Text(
                  rating.label,
                  textAlign: TextAlign.center,
                  style: context.type.caption.copyWith(
                    color: selected ? colors.iris : colors.slate,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PhotoPlaceholder extends StatelessWidget {
  const _PhotoPlaceholder({required this.added, required this.onTap});

  final bool added;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      button: true,
      label: added ? 'Foto ditambahkan' : 'Tambah foto',
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.card),
        child: ExcludeSemantics(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
            decoration: BoxDecoration(
              color: added ? colors.irisWash : Colors.transparent,
              borderRadius: BorderRadius.circular(AppRadius.card),
              border: Border.all(color: colors.hairline),
            ),
            child: Column(
              children: [
                Icon(
                  added
                      ? Icons.check_circle_rounded
                      : Icons.camera_alt_outlined,
                  color: added ? colors.iris : colors.slate,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  added
                      ? 'Foto ditambahkan (contoh)'
                      : 'Ketuk untuk tambah foto',
                  style: context.type.caption.copyWith(color: colors.slate),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
