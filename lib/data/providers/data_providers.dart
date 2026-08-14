import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/resource_model.dart';
import '../../domain/models/university_model.dart';
import '../../domain/models/user_model.dart';
import '../repositories/resource_repository.dart';
import '../repositories/university_repository.dart';
import '../repositories/user_repository.dart';

final userRepositoryProvider = Provider<UserRepository>((ref) {
  return UserRepository(FirebaseFirestore.instance);
});

final resourceRepositoryProvider = Provider<ResourceRepository>((ref) {
  return ResourceRepository(FirebaseFirestore.instance);
});

final universityRepositoryProvider = Provider<UniversityRepository>((ref) {
  return UniversityRepository(FirebaseFirestore.instance);
});

final universitiesProvider = FutureProvider<List<UniversityModel>>((ref) async {
  final repo = ref.watch(universityRepositoryProvider);
  return repo.getUniversities();
});

final userProfileStreamProvider = StreamProvider<UserModel?>((ref) {
  final userRepo = ref.watch(userRepositoryProvider);
  return FirebaseAuth.instance.authStateChanges().asyncExpand((user) {
    if (user == null) {
      return Stream.value(null);
    }
    return userRepo.watchUserProfile(user.uid);
  });
});

final personalizedResourcesProvider =
    FutureProvider<List<ResourceModel>>((ref) async {
  final userProfileAsync = ref.watch(userProfileStreamProvider);
  final userProfile = userProfileAsync.valueOrNull;

  if (userProfile == null) {
    return [];
  }

  final universityId = userProfile.universityId;
  final course = userProfile.course;
  final semester = userProfile.semester;

  if (universityId == null || course == null || semester == null) {
    return [];
  }

  final resourceRepo = ref.watch(resourceRepositoryProvider);
  return resourceRepo.getPersonalizedResources(
    universityId: universityId,
    course: course,
    semester: semester,
  );
});
