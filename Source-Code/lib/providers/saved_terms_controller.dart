import 'package:material_ui/material_ui.dart';

import '../services/storage_service.dart';

/// Manages bookmarked term IDs with optional [StorageService] persistence.
class SavedTermsController extends ChangeNotifier {
  SavedTermsController({
    StorageService? storage,
    Iterable<String> initialIds = const [],
  })  : _storage = storage, // ignore: prefer_initializing_formals
        _savedIds = {...initialIds};

  final StorageService? _storage;
  final Set<String> _savedIds;

  Set<String> get savedIds => Set.unmodifiable(_savedIds);

  bool isSaved(String id) => _savedIds.contains(id);

  /// Loads any previously saved term IDs from local storage.
  void load() {
    final stored = _storage?.getSavedTermIds();
    if (stored == null) return;
    _savedIds
      ..clear()
      ..addAll(stored);
    notifyListeners();
  }

  /// Toggles the saved status of [id] and returns the new saved state.
  Future<bool> toggle(String id) async {
    final added = _savedIds.add(id);
    if (!added) {
      _savedIds.remove(id);
    }
    notifyListeners();
    await _storage?.setSavedTermIds(_savedIds.toList());
    return added;
  }
}
