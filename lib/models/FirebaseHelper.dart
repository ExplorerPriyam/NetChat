import 'package:chatapp/models/UserModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseHelper {
  // Simple in-memory cache
  static final Map<String, UserModel> _userCache = {};
  static final Map<String, DateTime> _lastFetchTime = {};
  static const Duration _cacheDuration = Duration(minutes: 5);
  static const int _maxCacheSize = 100;

  static Future<UserModel?> getUserModelbyId(String uid) async {
    final now = DateTime.now();

    // Check cache first
    if (_userCache.containsKey(uid) && _lastFetchTime.containsKey(uid)) {
      final lastFetch = _lastFetchTime[uid]!;
      if (now.difference(lastFetch) < _cacheDuration) {
        return _userCache[uid];
      }
    }

    // Fetch from Firestore
    DocumentSnapshot docSnap =
        await FirebaseFirestore.instance.collection('users').doc(uid).get();

    if (docSnap.data() != null) {
      final userModel =
          UserModel.fromMap(docSnap.data() as Map<String, dynamic>);

      // Manage cache size
      if (_userCache.length >= _maxCacheSize) {
        // Simple eviction: clear all if full
        _userCache.clear();
        _lastFetchTime.clear();
      }

      // Update cache
      _userCache[uid] = userModel;
      _lastFetchTime[uid] = now;

      return userModel;
    }
    return null;
  }
}
