import 'package:chatapp/models/UserModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseHelper {
  static final Map<String, UserModel> _userCache = {};
  static final Map<String, DateTime> _lastFetchTime = {};
  static const Duration _cacheTtl = Duration(minutes: 5);

  static Future<UserModel?> getUserModelbyId(String uid) async {
    // Check cache
    if (_userCache.containsKey(uid) && _lastFetchTime.containsKey(uid)) {
      if (DateTime.now().difference(_lastFetchTime[uid]!) < _cacheTtl) {
        return _userCache[uid];
      }
    }

    UserModel? userModel;
    DocumentSnapshot docSnap =
        await FirebaseFirestore.instance.collection('users').doc(uid).get();
    if (docSnap.data() != null) {
      userModel = UserModel.fromMap(docSnap.data() as Map<String, dynamic>);

      // Update cache
      if (_userCache.length >= 100) {
        _userCache.clear();
        _lastFetchTime.clear();
      }
      _userCache[uid] = userModel;
      _lastFetchTime[uid] = DateTime.now();

      return userModel;
    }
    return null;
  }
}
