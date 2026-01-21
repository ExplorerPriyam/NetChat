import 'package:chatapp/models/UserModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CachedUserModel {
  final UserModel user;
  final DateTime timestamp;

  CachedUserModel(this.user, this.timestamp);
}

class FirebaseHelper {
  static final Map<String, CachedUserModel> _userCache = {};
  static const Duration _cacheDuration = Duration(minutes: 5);

  static Future<UserModel?> getUserModelbyId(String uid) async {
    final now = DateTime.now();

    // Check cache first
    if (_userCache.containsKey(uid)) {
      final cached = _userCache[uid]!;
      if (now.difference(cached.timestamp) < _cacheDuration) {
        return cached.user;
      } else {
        // Remove expired entry
        _userCache.remove(uid);
      }
    }

    UserModel? userModel;
    DocumentSnapshot docSnap =
        await FirebaseFirestore.instance.collection('users').doc(uid).get();

    if (docSnap.data() != null) {
      userModel = UserModel.fromMap(docSnap.data() as Map<String, dynamic>);

      // Update cache
      _userCache[uid] = CachedUserModel(userModel, now);

      return userModel;
    }
    return null;
  }
}
