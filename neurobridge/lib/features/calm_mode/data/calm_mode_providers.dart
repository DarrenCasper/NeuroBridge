import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show FutureProviderFamily;
import 'package:neurobridge/data/fixtures/seed_data.dart';
import 'package:neurobridge/features/calm_mode/data/in_memory_calm_mode_repository.dart';
import 'package:neurobridge/features/calm_mode/domain/calm_activity.dart';
import 'package:neurobridge/features/calm_mode/domain/calm_mode_repository.dart';
import 'package:neurobridge/features/calm_mode/domain/calm_session_record.dart';

/// Swapping in a real backend later means editing only this provider —
/// nothing that reads [calmModeRepositoryProvider] needs to change.
final Provider<CalmModeRepository> calmModeRepositoryProvider =
    Provider<CalmModeRepository>((ref) {
      return InMemoryCalmModeRepository(
        activities: seedCalmActivities,
        sessionRecords: seedCalmSessionRecords,
      );
    });

final FutureProvider<List<CalmActivity>> calmActivitiesProvider =
    FutureProvider<List<CalmActivity>>((ref) {
      return ref.watch(calmModeRepositoryProvider).getActivities();
    });

final FutureProviderFamily<List<CalmSessionRecord>, String>
calmSessionRecordsProvider =
    FutureProvider.family<List<CalmSessionRecord>, String>((ref, childId) {
      return ref.watch(calmModeRepositoryProvider).getSessionRecords(childId);
    });
