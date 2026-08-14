import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/presentation/screens/no_internet_screen.dart';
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
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _pageController.addListener(() {
      if (_pageController.hasClients) {
        final page = _pageController.page?.round() ?? 0;
        if (page != _currentPage) {
          setState(() {
            _currentPage = page;
          });
        }
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkConnectivity();
    });
  }

  Future<void> _checkConnectivity() async {
    final results = await Connectivity().checkConnectivity();
    if (results.contains(ConnectivityResult.none) || results.isEmpty) {
      if (mounted) {
        await Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const NoInternetScreen()),
        );
        if (mounted) {
          ref.invalidate(universitiesProvider);
        }
      }
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: Stack(
        children: [
          PageView(
            controller: _pageController,
            physics: const NeverScrollableScrollPhysics(),
            onPageChanged: (page) {
              setState(() {
                _currentPage = page;
              });
            },
            children: [
              SelectUniversityStep(pageController: _pageController),
              SelectCourseStep(pageController: _pageController),
              SelectSemesterStep(pageController: _pageController),
              const ProfileCreationLoadingStep(),
            ],
          ),
          if (_currentPage < 3)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: AnimatedBuilder(
                    animation: _pageController,
                    builder: (context, child) {
                      final currentStep = _currentPage.clamp(0, 2);
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(3, (index) {
                          final bool isCurrent = index == currentStep;
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            margin: const EdgeInsets.symmetric(horizontal: 4.0),
                            width: isCurrent ? 8.0 : 6.0,
                            height: isCurrent ? 8.0 : 6.0,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isCurrent
                                  ? const Color(0xFF4C6EF5)
                                  : const Color(0xFFCBD5E1),
                            ),
                          );
                        }),
                      );
                    },
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
