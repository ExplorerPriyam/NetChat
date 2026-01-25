import 'package:chatapp/models/UserModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CachedUser {
  final UserModel user;
  final DateTime timestamp;

  CachedUser(this.user, this.timestamp);
}

class FirebaseHelper {
  static final Map<String, CachedUser> _userCache = {};
  static const Duration _cacheDuration = Duration(minutes: 5);
  static const int _maxCacheSize = 100;

  static Future<UserModel?> getUserModelbyId(String uid) async {
    // Check cache
    if (_userCache.containsKey(uid)) {
      CachedUser cached = _userCache[uid]!;
      if (DateTime.now().difference(cached.timestamp) < _cacheDuration) {
        // Cache hit and valid
        return cached.user;
      } else {
        // Cache expired
        _userCache.remove(uid);
      }
    }

    UserModel? userModel;
    DocumentSnapshot docSnap =
        await FirebaseFirestore.instance.collection('users').doc(uid).get();

    if (docSnap.data() != null) {
      userModel = UserModel.fromMap(docSnap.data() as Map<String, dynamic>);

      // Update cache
      if (_userCache.length >= _maxCacheSize) {
        _userCache.clear(); // Simple eviction: clear all if full
      }
      _userCache[uid] = CachedUser(userModel, DateTime.now());

      return userModel;
    }
    return null;
  }
}
