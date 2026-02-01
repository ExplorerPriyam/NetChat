import 'package:chatapp/models/UserModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseHelper {
  static final Map<String, UserModel> _cache = {};

  static Future<UserModel?> getUserModelbyId(String uid) async {
    if (_cache.containsKey(uid)) {
      return _cache[uid];
    }

    UserModel? userModel;
    DocumentSnapshot docSnap =
        await FirebaseFirestore.instance.collection('users').doc(uid).get();
    if (docSnap.data() != null) {
      userModel = UserModel.fromMap(docSnap.data() as Map<String, dynamic>);
      _cache[uid] = userModel;

      if (_cache.length > 100) {
        _cache.clear();
      }

      return userModel;
    }
    return null;
  }

  static void invalidateCache(String uid) {
    _cache.remove(uid);
  }

  static void injectCacheForTesting(String uid, UserModel userModel) {
    _cache[uid] = userModel;
  }
}
