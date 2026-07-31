import 'package:neurobridge/features/calm_mode/domain/calm_activity.dart';
import 'package:neurobridge/features/calm_mode/domain/calm_session_record.dart';

abstract interface class CalmModeRepository {
  Future<List<CalmActivity>> getActivities();

  Future<List<CalmSessionRecord>> getSessionRecords(String childId);

  Future<void> recordSession(CalmSessionRecord record);
}
