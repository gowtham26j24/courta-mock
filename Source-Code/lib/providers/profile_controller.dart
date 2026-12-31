import 'package:material_ui/material_ui.dart';

import '../services/storage_service.dart';

/// Manages editable learner profile details with optional local persistence.
class ProfileController extends ChangeNotifier {
  ProfileController({
    StorageService? storage,
    String initialName = 'Courta Learner',
    String initialRole = 'Citizen & Legal Literacy Student',
  })  : _storage = storage, // ignore: prefer_initializing_formals
        _name = initialName,
        _role = initialRole;

  final StorageService? _storage;
  String _name;
  String _role;

  String get name => _name;
  String get role => _role;

  /// Up to two uppercase initials derived from [name] for the avatar badge.
  String get initials {
    final parts = _name
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return 'C';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return (parts[0].substring(0, 1) + parts[1].substring(0, 1)).toUpperCase();
  }

  void load() {
    final savedName = _storage?.getProfileName();
    final savedRole = _storage?.getProfileRole();
    if (savedName != null && savedName.trim().isNotEmpty) {
      _name = savedName.trim();
    }
    if (savedRole != null && savedRole.trim().isNotEmpty) {
      _role = savedRole.trim();
    }
    notifyListeners();
  }

  Future<void> updateProfile({
    required String name,
    required String role,
  }) async {
    final trimmedName = name.trim();
    final trimmedRole = role.trim();
    if (trimmedName.isEmpty) return;

    _name = trimmedName;
    _role = trimmedRole.isEmpty ? 'Courta Learner' : trimmedRole;
    notifyListeners();

    await _storage?.setProfileName(_name);
    await _storage?.setProfileRole(_role);
  }
}
