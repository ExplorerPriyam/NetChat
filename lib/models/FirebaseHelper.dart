import 'package:chatapp/models/UserModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseHelper {
  static final Map<String, UserModel> _userCache = {};
  static final Map<String, DateTime> _lastFetch = {};
  static const Duration _cacheDuration = Duration(minutes: 5);

  static Future<UserModel?> getUserModelbyId(String uid) async {
    final now = DateTime.now();

    // Check cache first
    if (_userCache.containsKey(uid)) {
      if (_lastFetch.containsKey(uid) &&
          now.difference(_lastFetch[uid]!) < _cacheDuration) {
        // Cache hit: Move to end (LRU-like behavior for insertion order maps)
        final user = _userCache.remove(uid)!;
        _userCache[uid] = user;
        return user;
      } else {
        // Cache expired
        _userCache.remove(uid);
        _lastFetch.remove(uid);
      }
    }

    UserModel? userModel;
    DocumentSnapshot docSnap =
        await FirebaseFirestore.instance.collection('users').doc(uid).get();

    if (docSnap.data() != null) {
      userModel = UserModel.fromMap(docSnap.data() as Map<String, dynamic>);

      // Eviction policy: remove oldest accessed if full
      if (_userCache.length >= 100) {
        final oldestKey = _userCache.keys.first;
        _userCache.remove(oldestKey);
        _lastFetch.remove(oldestKey);
      }

      _userCache[uid] = userModel;
      _lastFetch[uid] = now;

      return userModel;
    }
    return null;
  }
}
