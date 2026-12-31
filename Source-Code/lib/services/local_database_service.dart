import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../core/data/courta_data.dart';
import '../models/learning_item.dart';

/// Structured local database layer (JSON-backed over [SharedPreferences]).
///
/// Isolates persistence behind table-style CRUD methods so the backend can be
/// swapped to SQLite (`sqflite`) or Hive later without changing UI code.
class LocalDatabaseService {
  LocalDatabaseService(this._prefs);

  final SharedPreferences _prefs;

  static const String _quizHistoryTable = 'courta_db_quiz_history';
  static const String _notesTable = 'courta_db_term_notes';

  static Future<LocalDatabaseService> open() async {
    final prefs = await SharedPreferences.getInstance();
    return LocalDatabaseService(prefs);
  }

  /// Queries all offline-seeded court terms and learning entries.
  List<LearningEntry> getAllEntries() => CourtaData.entries;

  /// Records a structured quiz attempt row (`score`, `total`, `timestamp`).
  Future<void> insertQuizAttempt({
    required int score,
    required int total,
    DateTime? timestamp,
  }) async {
    final rows = getQuizHistory();
    rows.add({
      'score': score,
      'total': total,
      'percent': total == 0 ? 0 : ((score / total) * 100).round(),
      'timestamp': (timestamp ?? DateTime.now()).toIso8601String(),
    });
    await _prefs.setString(_quizHistoryTable, jsonEncode(rows));
  }

  /// Reads all recorded quiz attempts (oldest first).
  List<Map<String, dynamic>> getQuizHistory() {
    final raw = _prefs.getString(_quizHistoryTable);
    if (raw == null || raw.isEmpty) return [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded.cast<Map<String, dynamic>>();
  }

  /// Saves a personal study note attached to a specific [termId].
  Future<void> upsertNote(String termId, String note) async {
    final notes = getAllNotes();
    if (note.trim().isEmpty) {
      notes.remove(termId);
    } else {
      notes[termId] = note.trim();
    }
    await _prefs.setString(_notesTable, jsonEncode(notes));
  }

  /// Reads a saved study note for [termId], if any.
  String? getNote(String termId) => getAllNotes()[termId];

  /// Reads all personal study notes keyed by `termId`.
  Map<String, String> getAllNotes() {
    final raw = _prefs.getString(_notesTable);
    if (raw == null || raw.isEmpty) return {};
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return decoded.map((k, v) => MapEntry(k, v.toString()));
  }

  /// Exports structured quiz history and notes as a JSON backup string.
  String exportBackupJson() {
    return jsonEncode({
      'exportedAt': DateTime.now().toIso8601String(),
      'quizHistory': getQuizHistory(),
      'notes': getAllNotes(),
    });
  }

  /// Clears database tables managed by this service.
  Future<void> clearAll() async {
    await _prefs.remove(_quizHistoryTable);
    await _prefs.remove(_notesTable);
  }
}
