import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/models/resource_model.dart';

class ResourceRepository {
  final FirebaseFirestore _firestore;

  ResourceRepository(this._firestore);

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
        .orderBy('createdAt', descending: true)
        .get();

    return querySnapshot.docs
        .map((doc) => ResourceModel.fromFirestore(doc))
        .toList();
  }
}
