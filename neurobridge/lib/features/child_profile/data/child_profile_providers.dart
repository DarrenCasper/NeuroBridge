import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show FutureProviderFamily;
import 'package:neurobridge/data/fixtures/seed_data.dart';
import 'package:neurobridge/features/child_profile/data/in_memory_child_profile_repository.dart';
import 'package:neurobridge/features/child_profile/domain/caregiver.dart';
import 'package:neurobridge/features/child_profile/domain/child_profile.dart';
import 'package:neurobridge/features/child_profile/domain/child_profile_repository.dart';

/// Swapping in a real backend later means editing only this provider —
/// nothing that reads [childProfileRepositoryProvider] needs to change.
final Provider<ChildProfileRepository> childProfileRepositoryProvider =
    Provider<ChildProfileRepository>((ref) {
      return InMemoryChildProfileRepository(
        children: seedChildren,
        caregivers: seedCaregivers,
      );
    });

final FutureProvider<List<ChildProfile>> childrenProvider =
    FutureProvider<List<ChildProfile>>((ref) {
      return ref.watch(childProfileRepositoryProvider).getChildren();
    });

final FutureProviderFamily<List<Caregiver>, String> caregiversProvider =
    FutureProvider.family<List<Caregiver>, String>((ref, childId) {
      return ref.watch(childProfileRepositoryProvider).getCaregivers(childId);
    });

class SelectedChildId extends Notifier<String> {
  @override
  String build() => arkaId;

  // A named method reads more clearly than a bare setter at call sites
  // like `ref.read(selectedChildIdProvider.notifier).selectChild(id)`.
  // ignore: use_setters_to_change_properties
  void selectChild(String childId) => state = childId;
}

/// Which child's data every other tab reads. Defaults to Arka, the dense
/// fixture profile. The profile switcher writes to this via
/// `ref.read(selectedChildIdProvider.notifier).selectChild(childId)`.
final NotifierProvider<SelectedChildId, String> selectedChildIdProvider =
    NotifierProvider<SelectedChildId, String>(SelectedChildId.new);
