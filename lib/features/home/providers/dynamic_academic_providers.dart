import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../auth/data/auth_repository.dart';

/// Clean academic context data class representing the student's active enrollment details
class UserAcademicContext {
  final String universityId;
  final String courseId;
  final String syllabusScheme;
  final int semester;

  const UserAcademicContext({
    required this.universityId,
    required this.courseId,
    required this.syllabusScheme,
    required this.semester,
  });

  bool get isValid =>
      universityId.trim().isNotEmpty &&
      courseId.trim().isNotEmpty &&
      semester > 0;

  @override
  String toString() =>
      'UserAcademicContext(universityId: $universityId, courseId: $courseId, syllabusScheme: $syllabusScheme, semester: $semester)';
}

/// StreamProvider watching the current user's document in /users/{uid} in real-time
final userAcademicContextProvider = StreamProvider<UserAcademicContext?>((ref) {
  final authState = ref.watch(authStateChangesProvider);
  final user = authState.valueOrNull ?? FirebaseAuth.instance.currentUser;

  if (user == null) {
    return Stream.value(null);
  }

  return FirebaseFirestore.instance
      .collection('users')
      .doc(user.uid)
      .snapshots()
      .map((snapshot) {
    if (!snapshot.exists || snapshot.data() == null) {
      return null;
    }

    final data = snapshot.data()!;
    final universityId =
        (data['universityId'] ?? data['university_id'] ?? '')?.toString().trim() ?? '';
    final courseId =
        (data['courseId'] ?? data['course_id'] ?? data['course'] ?? '')?.toString().trim() ?? '';
    final syllabusScheme =
        (data['syllabusScheme'] ?? data['scheme'] ?? data['syllabus_scheme'] ?? '')?.toString().trim() ?? '';

    int semester = 0;
    final rawSem = data['semester'] ?? data['sem'];
    if (rawSem is int) {
      semester = rawSem;
    } else if (rawSem is num) {
      semester = rawSem.toInt();
    } else if (rawSem is String) {
      semester = int.tryParse(rawSem) ?? 0;
    }

    return UserAcademicContext(
      universityId: universityId,
      courseId: courseId,
      syllabusScheme: syllabusScheme,
      semester: semester,
    );
  });
});
