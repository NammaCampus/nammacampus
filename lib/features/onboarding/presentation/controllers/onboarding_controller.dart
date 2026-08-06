import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../auth/data/auth_repository.dart';

class OnboardingState {
  final String? universityId;
  final String? courseId;
  final int? semester;
  final bool isLoading;

  const OnboardingState({
    this.universityId,
    this.courseId,
    this.semester,
    this.isLoading = false,
  });

  OnboardingState copyWith({
    String? universityId,
    String? courseId,
    int? semester,
    bool? isLoading,
  }) {
    return OnboardingState(
      universityId: universityId ?? this.universityId,
      courseId: courseId ?? this.courseId,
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

  void setSemester(int sem) {
    state = state.copyWith(semester: sem);
  }

  Future<void> completeProfile(AuthRepository authRepo) async {
    final uni = state.universityId;
    final course = state.courseId;
    final sem = state.semester;

    if (uni == null || course == null || sem == null) {
      throw Exception('Please complete all selections before submitting.');
    }

    state = state.copyWith(isLoading: true);
    try {
      await authRepo.updateUserAcademicProfile(uni, course, sem);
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
