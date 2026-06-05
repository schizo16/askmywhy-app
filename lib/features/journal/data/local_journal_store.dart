import 'dart:convert';
import '../../../core/storage/local_storage.dart';
import '../domain/journal_entry.dart';

/// Stores journal entries locally via LocalStorage.
/// Keeps latest 100 entries.
class LocalJournalStore {
  static const _key = 'journal_entries';

  /// Load all entries, newest first.
  static Future<List<JournalEntry>> loadAll(LocalStorage storage) async {
    final raw = storage.getJsonList(_key);
    if (raw == null) return [];
    return raw
        .map((e) => JournalEntry.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// Save a new entry (prepended).
  static Future<void> save(LocalStorage storage, JournalEntry entry) async {
    final entries = await loadAll(storage);
    entries.insert(0, entry);
    // Keep latest 100
    if (entries.length > 100) {
      entries.removeRange(100, entries.length);
    }
    await storage.setJsonList(_key, entries.map((e) => e.toJson()).toList());
  }

  /// Update an existing entry in-place.
  static Future<void> update(LocalStorage storage, JournalEntry updated) async {
    final entries = await loadAll(storage);
    final idx = entries.indexWhere((e) => e.id == updated.id);
    if (idx == -1) return;
    entries[idx] = updated;
    await storage.setJsonList(_key, entries.map((e) => e.toJson()).toList());
  }

  /// Delete an entry by id.
  static Future<void> delete(LocalStorage storage, String id) async {
    final entries = await loadAll(storage);
    entries.removeWhere((e) => e.id == id);
    await storage.setJsonList(_key, entries.map((e) => e.toJson()).toList());
  }

  /// Get a single entry by id.
  static Future<JournalEntry?> getById(LocalStorage storage, String id) async {
    final entries = await loadAll(storage);
    try {
      return entries.firstWhere((e) => e.id == id);
    } catch (_) {
      return null;
    }
  }
}
