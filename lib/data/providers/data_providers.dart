import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/models/resource_model.dart';
import '../../domain/models/university_model.dart';
import '../../domain/models/user_model.dart';
import '../repositories/resource_repository.dart';
import '../repositories/university_repository.dart';
import '../repositories/user_repository.dart';

part 'data_providers.g.dart';

@riverpod
UserRepository userRepository(Ref ref) {
  return UserRepository(FirebaseFirestore.instance);
}

@riverpod
ResourceRepository resourceRepository(Ref ref) {
  return ResourceRepository(FirebaseFirestore.instance);
}

@riverpod
UniversityRepository universityRepository(Ref ref) {
  return UniversityRepository(FirebaseFirestore.instance);
}

@riverpod
Future<List<UniversityModel>> universities(Ref ref) async {
  final repo = ref.watch(universityRepositoryProvider);
  return repo.getUniversities();
}

@riverpod
Stream<UserModel?> userProfileStream(Ref ref) {
  final userRepo = ref.watch(userRepositoryProvider);
  return FirebaseAuth.instance.authStateChanges().asyncExpand((user) {
    if (user == null) {
      return Stream.value(null);
    }
    return userRepo.watchUserProfile(user.uid);
  });
}

@riverpod
Future<List<ResourceModel>> personalizedResources(Ref ref) async {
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
}
