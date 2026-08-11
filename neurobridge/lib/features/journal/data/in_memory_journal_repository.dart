import 'package:neurobridge/features/journal/domain/journal_entry.dart';
import 'package:neurobridge/features/journal/domain/journal_repository.dart';

class InMemoryJournalRepository implements JournalRepository {
  InMemoryJournalRepository({required List<JournalEntry> entries})
    : _entries = List.of(entries);

  final List<JournalEntry> _entries;

  @override
  Future<List<JournalEntry>> getEntries(String childId) async {
    final entries = _entries.where((e) => e.childId == childId).toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return entries;
  }

  @override
  Future<JournalEntry?> getEntry(String id) async {
    for (final entry in _entries) {
      if (entry.id == id) return entry;
    }
    return null;
  }

  @override
  Future<void> addEntry(JournalEntry entry) async {
    _entries.add(entry);
  }

  @override
  Future<void> updateEntry(JournalEntry entry) async {
    final index = _entries.indexWhere((e) => e.id == entry.id);
    if (index == -1) return;
    _entries[index] = entry;
  }
}
