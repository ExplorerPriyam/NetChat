import 'package:chatapp/models/UserModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseHelper {
  // ⚡ Bolt Optimization: Static cache to reduce redundant Firestore reads
  // and solve N+1 query performance issues in list views.
  static final Map<String, UserModel> _userCache = {};

  static Future<UserModel?> getUserModelbyId(String uid) async {
    // ⚡ Check cache first
    if (_userCache.containsKey(uid)) {
      return _userCache[uid];
    }

    UserModel? userModel;
    DocumentSnapshot docSnap =
        await FirebaseFirestore.instance.collection('users').doc(uid).get();

    if (docSnap.data() != null) {
      userModel = UserModel.fromMap(docSnap.data() as Map<String, dynamic>);

      // ⚡ Add to cache with simple eviction policy
      if (_userCache.length >= 100) {
         _userCache.clear();
      }
      _userCache[uid] = userModel;

      return userModel;
    }
    return null;
  }
}
