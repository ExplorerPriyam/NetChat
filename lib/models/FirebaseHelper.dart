import 'package:chatapp/models/UserModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseHelper {
  static final Map<String, UserModel> _userCache = {};
  static final Map<String, DateTime> _lastFetch = {};
  static const Duration _cacheDuration = Duration(minutes: 5);

  static Future<UserModel?> getUserModelbyId(String uid) async {
    // Check cache
    if (_userCache.containsKey(uid) && _lastFetch.containsKey(uid)) {
      if (DateTime.now().difference(_lastFetch[uid]!) < _cacheDuration) {
        return _userCache[uid];
      } else {
        _userCache.remove(uid);
        _lastFetch.remove(uid);
      }
    }

    UserModel? userModel;
    DocumentSnapshot docSnap =
        await FirebaseFirestore.instance.collection('users').doc(uid).get();
    if (docSnap.data() != null) {
      userModel = UserModel.fromMap(docSnap.data() as Map<String, dynamic>);

      // Update cache
      _userCache[uid] = userModel;
      _lastFetch[uid] = DateTime.now();

      // Prevent memory leak
      if (_userCache.length > 100) {
        _userCache.clear();
        _lastFetch.clear();
      }

      return userModel;
    }
    return null;
  }
}
