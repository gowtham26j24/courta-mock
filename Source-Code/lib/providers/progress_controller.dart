import 'package:material_ui/material_ui.dart';

import '../services/storage_service.dart';

/// Tracks completed learning topics and quiz score history with persistence.
class ProgressController extends ChangeNotifier {
  ProgressController({
    StorageService? storage,
    Iterable<String> initialCompleted = const [],
    List<String> initialQuizScores = const [],
  })  : _storage = storage, // ignore: prefer_initializing_formals
        _completedIds = {...initialCompleted},
        _quizScores = List<String>.from(initialQuizScores);

  final StorageService? _storage;
  final Set<String> _completedIds;
  final List<String> _quizScores;

  Set<String> get completedIds => Set.unmodifiable(_completedIds);

  /// Raw list of quiz scores encoded as `"score/total"` (newest last).
  List<String> get quizScores => List.unmodifiable(_quizScores);

  int get completedCount => _completedIds.length;

  int get quizzesTaken => _quizScores.length;

  bool isCompleted(String topicId) => _completedIds.contains(topicId);

  /// Best quiz percentage achieved (0–100), or null if no quiz taken yet.
  int? get bestQuizPercent {
    if (_quizScores.isEmpty) return null;
    var best = 0;
    for (final raw in _quizScores) {
      final parts = raw.split('/');
      if (parts.length != 2) continue;
      final score = int.tryParse(parts[0]) ?? 0;
      final total = int.tryParse(parts[1]) ?? 0;
      if (total <= 0) continue;
      final pct = ((score / total) * 100).round();
      if (pct > best) best = pct;
    }
    return best;
  }

  /// Overall topic completion ratio in `[0.0, 1.0]`.
  double completionRatio(int totalTopics) {
    if (totalTopics <= 0) return 0;
    return (_completedIds.length / totalTopics).clamp(0.0, 1.0);
  }

  void load() {
    final storedTopics = _storage?.getCompletedTopicIds();
    final storedScores = _storage?.getQuizScores();
    if (storedTopics != null) {
      _completedIds
        ..clear()
        ..addAll(storedTopics);
    }
    if (storedScores != null) {
      _quizScores
        ..clear()
        ..addAll(storedScores);
    }
    notifyListeners();
  }

  Future<void> markTopicCompleted(String topicId) async {
    if (!_completedIds.add(topicId)) return;
    notifyListeners();
    await _storage?.setCompletedTopicIds(_completedIds.toList());
  }

  Future<void> recordQuizScore(int score, int total) async {
    _quizScores.add('$score/$total');
    notifyListeners();
    await _storage?.setQuizScores(_quizScores);
  }
}
