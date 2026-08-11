import 'package:neurobridge/features/journal/domain/journal_entry.dart';

abstract interface class JournalRepository {
  Future<List<JournalEntry>> getEntries(String childId);

  Future<JournalEntry?> getEntry(String id);

  Future<void> addEntry(JournalEntry entry);

  Future<void> updateEntry(JournalEntry entry);
}
