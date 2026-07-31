import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show FutureProviderFamily;
import 'package:neurobridge/data/fixtures/seed_data.dart';
import 'package:neurobridge/features/journal/data/in_memory_journal_repository.dart';
import 'package:neurobridge/features/journal/domain/journal_entry.dart';
import 'package:neurobridge/features/journal/domain/journal_repository.dart';

/// Swapping in a real backend later means editing only this provider —
/// nothing that reads [journalRepositoryProvider] needs to change.
final Provider<JournalRepository> journalRepositoryProvider =
    Provider<JournalRepository>((ref) {
      return InMemoryJournalRepository(entries: seedJournalEntries);
    });

final FutureProviderFamily<List<JournalEntry>, String> journalEntriesProvider =
    FutureProvider.family<List<JournalEntry>, String>((ref, childId) {
      return ref.watch(journalRepositoryProvider).getEntries(childId);
    });

final FutureProviderFamily<JournalEntry?, String> journalEntryProvider =
    FutureProvider.family<JournalEntry?, String>((ref, id) {
      return ref.watch(journalRepositoryProvider).getEntry(id);
    });
