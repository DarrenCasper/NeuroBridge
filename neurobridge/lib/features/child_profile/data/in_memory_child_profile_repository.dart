import 'package:neurobridge/features/child_profile/domain/caregiver.dart';
import 'package:neurobridge/features/child_profile/domain/child_profile.dart';
import 'package:neurobridge/features/child_profile/domain/child_profile_repository.dart';

class InMemoryChildProfileRepository implements ChildProfileRepository {
  InMemoryChildProfileRepository({
    required List<ChildProfile> children,
    required List<Caregiver> caregivers,
  }) : _children = children,
       _caregivers = caregivers;

  final List<ChildProfile> _children;
  final List<Caregiver> _caregivers;

  @override
  Future<List<ChildProfile>> getChildren() async {
    return List.unmodifiable(_children);
  }

  @override
  Future<List<Caregiver>> getCaregivers(String childId) async {
    return _caregivers.where((c) => c.childId == childId).toList();
  }
}
