import 'package:chatapp/models/UserModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

class _CachedUserModel {
  final UserModel userModel;
  final DateTime timestamp;
  _CachedUserModel(this.userModel, this.timestamp);
}

class FirebaseHelper {
  static final Map<String, _CachedUserModel> _cache = {};
  static const Duration _cacheDuration = Duration(minutes: 5);
  static const int _maxCacheSize = 100;

  @visibleForTesting
  static void injectCache(String uid, UserModel user, DateTime timestamp) {
    _cache[uid] = _CachedUserModel(user, timestamp);
  }

  @visibleForTesting
  static void clearCache() {
    _cache.clear();
  }

  static void invalidateCache(String uid) {
    _cache.remove(uid);
  }

  static Future<UserModel?> getUserModelbyId(String uid) async {
    final now = DateTime.now();

    // Check cache
    if (_cache.containsKey(uid)) {
      final cached = _cache[uid]!;
      if (now.difference(cached.timestamp) < _cacheDuration) {
        return cached.userModel;
      } else {
        _cache.remove(uid);
      }
    }

    UserModel? userModel;
    DocumentSnapshot docSnap =
        await FirebaseFirestore.instance.collection('users').doc(uid).get();

    if (docSnap.data() != null) {
      userModel = UserModel.fromMap(docSnap.data() as Map<String, dynamic>);

      // Add to cache
      if (_cache.length >= _maxCacheSize) {
        _cache.remove(_cache.keys.first);
      }
      _cache[uid] = _CachedUserModel(userModel, now);

      return userModel;
    }
    return null;
  }
}
