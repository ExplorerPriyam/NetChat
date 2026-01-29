import 'package:chatapp/models/UserModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

class FirebaseHelper {
  // Simple in-memory cache to prevent N+1 reads
  static final Map<String, UserModel> _userCache = {};
  static const int _maxCacheSize = 100;

  static Future<UserModel?> getUserModelbyId(String uid) async {
    // Check cache first
    if (_userCache.containsKey(uid)) {
      return _userCache[uid];
    }

    UserModel? userModel;
    DocumentSnapshot docSnap =
        await FirebaseFirestore.instance.collection('users').doc(uid).get();

    if (docSnap.data() != null) {
      userModel = UserModel.fromMap(docSnap.data() as Map<String, dynamic>);

      // Manage cache size (FIFO eviction)
      if (_userCache.length >= _maxCacheSize) {
        _userCache.remove(_userCache.keys.first);
      }
      _userCache[uid] = userModel;

      return userModel;
    }
    return null;
  }

  /// Manually invalidate cache for a specific user.
  /// Call this when a user profile is updated.
  static void invalidateCache(String uid) {
    _userCache.remove(uid);
  }

  @visibleForTesting
  static void injectCacheForTesting(String uid, UserModel user) {
    _userCache[uid] = user;
  }
}
