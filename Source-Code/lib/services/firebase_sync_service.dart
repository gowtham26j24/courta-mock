/// Cloud sync contract for storing Courta learner profiles, bookmarks, and
/// learning progress in Firebase (Cloud Firestore + Firebase Auth).
///
/// The default [NoOpFirebaseSyncService] keeps the app working offline until
/// you configure a Firebase project (`flutterfire configure`) and supply a
/// Firestore-backed implementation.
abstract interface class FirebaseSyncService {
  Future<void> syncProfile({
    required String userId,
    required String name,
    required String role,
  });

  Future<Map<String, String>?> fetchProfile(String userId);

  Future<void> syncBookmarks({
    required String userId,
    required List<String> termIds,
  });

  Future<List<String>> fetchBookmarks(String userId);

  Future<void> syncProgress({
    required String userId,
    required List<String> completedTopicIds,
    required List<String> quizScores,
  });

  Future<({List<String> completedTopicIds, List<String> quizScores})>
      fetchProgress(String userId);
}

/// Offline-safe default implementation used before Firebase is configured.
class NoOpFirebaseSyncService implements FirebaseSyncService {
  const NoOpFirebaseSyncService();

  @override
  Future<void> syncProfile({
    required String userId,
    required String name,
    required String role,
  }) async {}

  @override
  Future<Map<String, String>?> fetchProfile(String userId) async => null;

  @override
  Future<void> syncBookmarks({
    required String userId,
    required List<String> termIds,
  }) async {}

  @override
  Future<List<String>> fetchBookmarks(String userId) async => const [];

  @override
  Future<void> syncProgress({
    required String userId,
    required List<String> completedTopicIds,
    required List<String> quizScores,
  }) async {}

  @override
  Future<({List<String> completedTopicIds, List<String> quizScores})>
      fetchProgress(String userId) async {
    return (completedTopicIds: const <String>[], quizScores: const <String>[]);
  }
}

/*
Example Firestore implementation after running:
  flutter pub add firebase_core firebase_auth cloud_firestore
  flutterfire configure

Collection paths (protected by Source-Code/firestore.rules):
  users/{userId}                   -> profile { name, role, updatedAt }
  users/{userId}/data/bookmarks    -> { termIds: [...], updatedAt }
  users/{userId}/data/progress     -> { completedTopicIds: [...], quizScores: [...], updatedAt }
*/
