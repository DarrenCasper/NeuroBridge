import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:neurobridge/core/router/routes.dart';
import 'package:neurobridge/core/theme/app_spacing.dart';
import 'package:neurobridge/core/widgets/nb_button.dart';
import 'package:neurobridge/features/child_profile/data/child_profile_providers.dart';
import 'package:neurobridge/features/child_profile/domain/caregiver_role.dart';
import 'package:neurobridge/features/child_profile/presentation/profile_switcher_sheet.dart';
import 'package:neurobridge/features/home/domain/greeting.dart';
import 'package:neurobridge/features/home/domain/neuro_insight.dart';
import 'package:neurobridge/features/home/widgets/home_header.dart';
import 'package:neurobridge/features/home/widgets/neuro_insight_card.dart';
import 'package:neurobridge/features/home/widgets/notifications_sheet.dart';
import 'package:neurobridge/features/home/widgets/quality_time_card.dart';
import 'package:neurobridge/features/home/widgets/recent_entries_section.dart';
import 'package:neurobridge/features/home/widgets/week_ribbon.dart';
import 'package:neurobridge/features/journal/data/journal_providers.dart';
import 'package:neurobridge/features/journal/domain/journal_entry.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final childId = ref.watch(selectedChildIdProvider);
    final childrenAsync = ref.watch(childrenProvider);
    final caregiversAsync = ref.watch(caregiversProvider(childId));
    final entriesAsync = ref.watch(journalEntriesProvider(childId));

    final children = childrenAsync.value;
    final child = children?.firstWhere(
      (c) => c.id == childId,
      orElse: () => children.first,
    );
    final entries = entriesAsync.value;

    if (child == null || entries == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final caregiverName =
        caregiversAsync.value
            ?.where((caregiver) => caregiver.role == CaregiverRole.orangTua)
            .map((caregiver) => caregiver.name)
            .firstOrNull ??
        'kamu';

    void openEntry(JournalEntry entry) {
      unawaited(
        context.push(Routes.journalDetail.replaceFirst(':id', entry.id)),
      );
    }

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenEdge,
                AppSpacing.lg,
                AppSpacing.screenEdge,
                AppSpacing.huge,
              ),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  HomeHeader(
                    childEmoji: child.avatarEmoji,
                    childName: child.name,
                    greeting: greetingForHour(DateTime.now().hour),
                    caregiverName: caregiverName,
                    hasUnreadNotification: true,
                    onAvatarTap: () =>
                        unawaited(showProfileSwitcherSheet(context)),
                    onBellTap: () => unawaited(showNotificationsSheet(context)),
                  ),
                  const SizedBox(height: AppSpacing.sectionGap),
                  WeekRibbon(entries: entries, onEntryTap: openEntry),
                  const SizedBox(height: AppSpacing.sectionGap),
                  Row(
                    children: [
                      Expanded(
                        child: NbButton(
                          label: 'Catat emosi',
                          icon: Icons.add_reaction_outlined,
                          expand: true,
                          onPressed: () => context.go(Routes.cards),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: NbButton(
                          label: 'Tulis jurnal',
                          icon: Icons.edit_note_rounded,
                          variant: NbButtonVariant.secondary,
                          expand: true,
                          onPressed: () => context.go(Routes.journal),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sectionGap),
                  NeuroInsightCard(insight: computeNeuroInsight(entries)),
                  const SizedBox(height: AppSpacing.sectionGap),
                  RecentEntriesSection(
                    entries: entries.take(5).toList(),
                    onEntryTap: openEntry,
                    onSeeAll: () => context.go(Routes.journal),
                  ),
                  const SizedBox(height: AppSpacing.sectionGap),
                  const QualityTimeCard(),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
