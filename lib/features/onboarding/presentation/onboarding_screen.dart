import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'steps/profile_creation_loading_step.dart';
import 'steps/select_course_step.dart';
import 'steps/select_semester_step.dart';
import 'steps/select_university_step.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          SelectUniversityStep(pageController: _pageController),
          SelectCourseStep(pageController: _pageController),
          SelectSemesterStep(pageController: _pageController),
          const ProfileCreationLoadingStep(),
        ],
      ),
    );
  }
}
