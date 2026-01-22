import 'package:chatapp/models/UserModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class _CachedUser {
  final UserModel userModel;
  final DateTime timestamp;

  _CachedUser(this.userModel, this.timestamp);
}

class FirebaseHelper {
  static final Map<String, _CachedUser> _userCache = {};
  static const Duration _cacheDuration = Duration(minutes: 5);

  static Future<UserModel?> getUserModelbyId(String uid) async {
    // Check cache first
    if (_userCache.containsKey(uid)) {
      final cached = _userCache[uid]!;
      if (DateTime.now().difference(cached.timestamp) < _cacheDuration) {
        return cached.userModel;
      }
    }

    // Fetch from Firestore
    DocumentSnapshot docSnap =
        await FirebaseFirestore.instance.collection('users').doc(uid).get();

    if (docSnap.data() != null) {
      final userModel = UserModel.fromMap(docSnap.data() as Map<String, dynamic>);

      // Update cache
      _userCache[uid] = _CachedUser(userModel, DateTime.now());

      return userModel;
    }

    return null;
  }
}
