import 'package:chatapp/models/UserModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseHelper {
  static Map<String, UserModel> _userCache = {};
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

      // Update cache
      if (_userCache.length >= _maxCacheSize) {
        _userCache.clear();
      }
      _userCache[uid] = userModel;

      return userModel;
    }
    return null;
  }

  static void invalidateCache(String uid) {
    _userCache.remove(uid);
  }
}
