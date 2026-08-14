import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/models/resource_model.dart';
import 'dynamic_academic_providers.dart';

/// Dynamic StreamProvider fetching all resources for the user's active academic context
final universityResourcesProvider = StreamProvider<List<ResourceModel>>((ref) {
  final contextAsync = ref.watch(userAcademicContextProvider);
  final academicContext = contextAsync.valueOrNull;

  if (academicContext == null || !academicContext.isValid) {
    return Stream.value([]);
  }

  Query query = FirebaseFirestore.instance
      .collection('resources')
      .where('universityId', isEqualTo: academicContext.universityId)
      .where('semester', isEqualTo: academicContext.semester);

  return query.snapshots().map((snapshot) {
    return snapshot.docs
        .map((doc) => ResourceModel.fromFirestore(doc))
        .toList();
  });
});

/// Dynamic StreamProvider.family fetching resources for a specific subject matching the user's complete academic context
final subjectResourcesProvider =
    StreamProvider.family<List<ResourceModel>, String>((ref, subjectCode) {
  final contextAsync = ref.watch(userAcademicContextProvider);
  final academicContext = contextAsync.valueOrNull;

  if (academicContext == null || !academicContext.isValid) {
    return Stream.value([]);
  }

  Query query = FirebaseFirestore.instance
      .collection('resources')
      .where('universityId', isEqualTo: academicContext.universityId)
      .where('semester', isEqualTo: academicContext.semester);

  return query.snapshots().map((snapshot) {
    final cleanCode = subjectCode.trim().toLowerCase();

    return snapshot.docs.map((doc) => ResourceModel.fromFirestore(doc)).where((r) {
      // Check subject match by subjectCode or subjectName
      final matchesCode = r.subjectCode.trim().toLowerCase() == cleanCode;
      final matchesName = r.subjectName.trim().toLowerCase() == cleanCode;
      if (!matchesCode && !matchesName) return false;

      return true;
    }).toList();
  });
});
