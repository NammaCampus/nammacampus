import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/models/university_model.dart';

/// Repository for fetching university metadata from Firestore collection 'universities'.
class UniversityRepository {
  final FirebaseFirestore _firestore;

  UniversityRepository(this._firestore);

  /// Fetch all universities from '/universities' collection
  Future<List<UniversityModel>> getUniversities() async {
    final snapshot = await _firestore.collection('universities').get();
    return snapshot.docs
        .map((doc) => UniversityModel.fromFirestore(doc))
        .toList();
  }
}
