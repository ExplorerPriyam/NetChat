import 'package:chatapp/models/UserModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseHelper {
  // Simple in-memory cache to prevent N+1 queries
  // Limits Firestore reads when scrolling lists or rebuilding UI
  static final Map<String, UserModel> _userCache = {};

  static Future<UserModel?> getUserModelbyId(String uid) async {
    // 1. Check cache first
    if (_userCache.containsKey(uid)) {
      return _userCache[uid];
    }

    // 2. Fetch from network if not cached
    UserModel? userModel;
    DocumentSnapshot docSnap =
        await FirebaseFirestore.instance.collection('users').doc(uid).get();

    if (docSnap.data() != null) {
      userModel = UserModel.fromMap(docSnap.data() as Map<String, dynamic>);

      // 3. Store in cache with basic eviction policy
      // If cache gets too big, clear it to avoid memory leaks
      if (_userCache.length > 100) {
        _userCache.clear();
      }
      _userCache[uid] = userModel;

      return userModel;
    }
    return null;
  }
}
