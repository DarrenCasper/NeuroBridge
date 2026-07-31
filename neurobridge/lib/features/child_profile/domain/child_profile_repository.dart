import 'package:neurobridge/features/child_profile/domain/caregiver.dart';
import 'package:neurobridge/features/child_profile/domain/child_profile.dart';

abstract interface class ChildProfileRepository {
  Future<List<ChildProfile>> getChildren();

  Future<List<Caregiver>> getCaregivers(String childId);
}
