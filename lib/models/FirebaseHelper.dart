import 'package:chatapp/models/UserModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseHelper {
  // Static cache to store fetched UserModels
  static final Map<String, UserModel> _userCache = {};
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

      // Store in cache if not null
      if (userModel != null) {
        // Simple eviction policy: if cache is full, clear it to prevent memory leaks
        // A more complex LRU would be better, but this fits the "simple/small" constraint
        if (_userCache.length >= _maxCacheSize) {
          _userCache.clear();
        }
        _userCache[uid] = userModel;
      }

      return userModel;
    }
    return null;
  }

  // Method to manually clear cache for a specific user (e.g., after profile update)
  static void clearCache(String uid) {
    _userCache.remove(uid);
  }
}
