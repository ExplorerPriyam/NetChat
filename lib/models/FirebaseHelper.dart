import 'package:chatapp/models/UserModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseHelper {
  static final Map<String, UserModel> _userCache = {};

  static Future<UserModel?> getUserModelbyId(String uid) async {
    // ⚡ Bolt: Check cache to prevent N+1 Firestore reads
    if (_userCache.containsKey(uid)) {
      return _userCache[uid];
    }

    UserModel? userModel;
    DocumentSnapshot docSnap =
        await FirebaseFirestore.instance.collection('users').doc(uid).get();

    if (docSnap.data() != null) {
      userModel = UserModel.fromMap(docSnap.data() as Map<String, dynamic>);

      // ⚡ Bolt: Cache the result
      if (_userCache.length >= 100) {
        _userCache.clear(); // Simple eviction policy
      }
      _userCache[uid] = userModel;

      return userModel;
    }
    return null;
  }
}
