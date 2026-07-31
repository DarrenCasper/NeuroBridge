import 'package:neurobridge/features/calm_mode/domain/calm_activity.dart';
import 'package:neurobridge/features/calm_mode/domain/calm_mode_repository.dart';
import 'package:neurobridge/features/calm_mode/domain/calm_session_record.dart';

class InMemoryCalmModeRepository implements CalmModeRepository {
  InMemoryCalmModeRepository({
    required List<CalmActivity> activities,
    required List<CalmSessionRecord> sessionRecords,
  }) : _activities = activities,
       _sessionRecords = List.of(sessionRecords);

  final List<CalmActivity> _activities;
  final List<CalmSessionRecord> _sessionRecords;

  @override
  Future<List<CalmActivity>> getActivities() async {
    return List.unmodifiable(_activities);
  }

  @override
  Future<List<CalmSessionRecord>> getSessionRecords(String childId) async {
    return _sessionRecords.where((r) => r.childId == childId).toList();
  }

  @override
  Future<void> recordSession(CalmSessionRecord record) async {
    _sessionRecords.add(record);
  }
}
