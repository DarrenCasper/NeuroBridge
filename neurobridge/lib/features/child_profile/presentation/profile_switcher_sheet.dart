import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:neurobridge/core/theme/app_colors.dart';
import 'package:neurobridge/core/theme/app_spacing.dart';
import 'package:neurobridge/core/theme/app_typography.dart';
import 'package:neurobridge/features/child_profile/data/child_profile_providers.dart';
import 'package:neurobridge/features/child_profile/domain/child_profile.dart';
import 'package:posthog_flutter/posthog_flutter.dart';

/// Bottom sheet listing every child profile so a caregiver can switch which
/// child's data the rest of the app reads.
Future<void> showProfileSwitcherSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (context) => const _ProfileSwitcherSheet(),
  );
}

class _ProfileSwitcherSheet extends ConsumerWidget {
  const _ProfileSwitcherSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final childrenAsync = ref.watch(childrenProvider);
    final selectedId = ref.watch(selectedChildIdProvider);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.screenEdge,
          0,
          AppSpacing.screenEdge,
          AppSpacing.xxl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Pilih profil anak', style: context.type.title),
            const SizedBox(height: AppSpacing.lg),
            childrenAsync.when(
              data: (children) => Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final child in children)
                    _ChildRow(
                      child: child,
                      selected: child.id == selectedId,
                      onTap: () {
                        if (child.id != selectedId) {
                          unawaited(
                            Posthog().capture(
                              eventName: 'child_profile_switched',
                            ),
                          );
                        }
                        ref
                            .read(selectedChildIdProvider.notifier)
                            .selectChild(child.id);
                        Navigator.of(context).pop();
                      },
                    ),
                ],
              ),
              loading: () => const Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.xxl),
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (error, stack) => Text(
                'Gagal memuat: $error',
                style: context.type.body.copyWith(color: colors.slate),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChildRow extends StatelessWidget {
  const _ChildRow({
    required this.child,
    required this.selected,
    required this.onTap,
  });

  final ChildProfile child;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Material(
      color: selected ? colors.irisWash : Colors.transparent,
      borderRadius: BorderRadius.circular(AppRadius.card),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.card),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.md,
          ),
          child: Row(
            children: [
              Semantics(
                label: child.name,
                excludeSemantics: true,
                child: CircleAvatar(
                  radius: 24,
                  backgroundColor: colors.irisWash,
                  child: Text(
                    child.avatarEmoji,
                    style: const TextStyle(fontSize: 24),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(child.name, style: context.type.subtitle),
                    Text(
                      '${child.age} tahun',
                      style: context.type.caption.copyWith(
                        color: colors.slate,
                      ),
                    ),
                  ],
                ),
              ),
              if (selected)
                Icon(Icons.check_circle_rounded, color: colors.iris),
            ],
          ),
        ),
      ),
    );
  }
}
