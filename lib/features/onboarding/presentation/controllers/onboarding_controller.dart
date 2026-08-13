import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/course_utils.dart';
import '../../../auth/data/auth_repository.dart';

class OnboardingState {
  final String? universityId;
  final String? courseId;
  final String? syllabusScheme;
  final int? semester;
  final bool isLoading;

  const OnboardingState({
    this.universityId,
    this.courseId,
    this.syllabusScheme = '2022',
    this.semester,
    this.isLoading = false,
  });

  OnboardingState copyWith({
    String? universityId,
    String? courseId,
    String? syllabusScheme,
    int? semester,
    bool? isLoading,
  }) {
    return OnboardingState(
      universityId: universityId ?? this.universityId,
      courseId: courseId ?? this.courseId,
      syllabusScheme: syllabusScheme ?? this.syllabusScheme,
      semester: semester ?? this.semester,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class OnboardingController extends StateNotifier<OnboardingState> {
  OnboardingController() : super(const OnboardingState());

  void setUniversityId(String id) {
    state = state.copyWith(universityId: id);
  }

  void setCourseId(String id) {
    state = state.copyWith(courseId: id);
  }

  void setSyllabusScheme(String scheme) {
    state = state.copyWith(syllabusScheme: scheme);
  }

  void setSemester(int sem) {
    state = state.copyWith(semester: sem);
  }

  Future<void> completeProfile(AuthRepository authRepo) async {
    final uni = state.universityId;
    final course = state.courseId;
    final sem = state.semester;
    final scheme = state.syllabusScheme ?? '2022';

    if (uni == null || course == null || sem == null) {
      throw Exception('Please complete all selections before submitting.');
    }

    state = state.copyWith(isLoading: true);
    try {
      final normalizedId = CourseUtils.normalizeCourseId(course);
      final displayName = CourseUtils.getDisplayName(course, fallback: course);

      await authRepo.updateUserAcademicProfile(
        universityId: uni,
        courseId: normalizedId,
        courseName: displayName,
        semester: sem,
        syllabusScheme: scheme,
      );
    } catch (e) {
      debugPrint('Error completing onboarding profile: $e');
      rethrow;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  void reset() {
    state = const OnboardingState();
  }
}

final onboardingControllerProvider =
    StateNotifierProvider<OnboardingController, OnboardingState>((ref) {
  return OnboardingController();
});
