import 'package:chatapp/models/UserModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseHelper {
  // Simple in-memory cache to store user models.
  // This reduces the number of Firestore reads, especially in lists where
  // the same user might be fetched multiple times (N+1 problem).
  static final Map<String, UserModel> _userCache = {};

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
      // Store in cache
      _userCache[uid] = userModel;
      return userModel;
    }
    return null;
  }

  // Method to manually clear cache for a user, e.g., after profile update
  static void clearCache(String uid) {
    _userCache.remove(uid);
  }
}
