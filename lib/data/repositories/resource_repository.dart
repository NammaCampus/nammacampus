import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/models/resource_model.dart';

class ResourceRepository {
  final FirebaseFirestore _firestore;

  ResourceRepository(this._firestore);

  /// Fetch all resources for a specific subject by matching subjectCode in Firestore
  Future<List<ResourceModel>> getResourcesBySubject(String subjectCode) async {
    final querySnapshot = await _firestore
        .collection('resources')
        .where('subjectCode', isEqualTo: subjectCode)
        .get();

    return querySnapshot.docs
        .map((doc) => ResourceModel.fromFirestore(doc))
        .toList();
  }

  /// Fetch personalized resources matching user's universityId, course, and semester
  Future<List<ResourceModel>> getPersonalizedResources({
    required String universityId,
    required String course,
    required int semester,
  }) async {
    final querySnapshot = await _firestore
        .collection('resources')
        .where('universityId', isEqualTo: universityId)
        .where('course', isEqualTo: course)
        .where('semester', isEqualTo: semester)
        .get();

    return querySnapshot.docs
        .map((doc) => ResourceModel.fromFirestore(doc))
        .toList();
  }
}
