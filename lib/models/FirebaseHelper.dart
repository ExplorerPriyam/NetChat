import 'package:chatapp/models/UserModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseHelper {
  // Simple in-memory cache to prevent N+1 reads
  static final Map<String, UserModel> _userCache = {};

  // Prevent memory leaks by limiting cache size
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

      // Implement simple cache eviction if we exceed size limit
      if (_userCache.length >= _maxCacheSize) {
        _userCache.clear();
      }

      _userCache[uid] = userModel;
      return userModel;
    }
    return null;
  }
}
