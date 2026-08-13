import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/utils/course_utils.dart';
import '../../domain/models/user_model.dart';

class UserRepository {
  final FirebaseFirestore _firestore;

  UserRepository(this._firestore);

  Future<UserModel?> getUserProfile(String uid) async {
    final doc = await _firestore.collection('users').doc(uid).get();
    if (!doc.exists || doc.data() == null) {
      return null;
    }
    return UserModel.fromFirestore(doc);
  }

  Stream<UserModel?> watchUserProfile(String uid) {
    return _firestore.collection('users').doc(uid).snapshots().map((doc) {
      if (!doc.exists || doc.data() == null) {
        return null;
      }
      return UserModel.fromFirestore(doc);
    });
  }

  Future<void> saveUserProfile(UserModel user) async {
    final data = Map<String, dynamic>.from(user.toJson());
    
    // Ensure courseId is always synchronized to normalized ID
    if (user.course != null && user.course!.isNotEmpty) {
      data['courseId'] = CourseUtils.normalizeCourseId(user.course);
    } else if (user.courseId != null && user.courseId!.isNotEmpty) {
      data['courseId'] = CourseUtils.normalizeCourseId(user.courseId);
    }
    
    data['updatedAt'] = FieldValue.serverTimestamp();

    await _firestore
        .collection('users')
        .doc(user.uid)
        .set(data, SetOptions(merge: true));
  }
}
