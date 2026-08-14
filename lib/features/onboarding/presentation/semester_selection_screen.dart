import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../auth/data/auth_repository.dart';
import 'controllers/onboarding_controller.dart';
import '../providers/semester_selection_provider.dart';

/// SemesterSelectionScreen implementing the 'Select Your Semester' UI matching the visual design.
class SemesterSelectionScreen extends ConsumerWidget {
  final PageController? pageController;

  const SemesterSelectionScreen({
    super.key,
    this.pageController,
  });

  static const List<Map<String, dynamic>> yearsData = [
    {
      'year': 'First Year',
      'icon': Icons.school_outlined,
      'semesters': [1, 2],
    },
    {
      'year': 'Second Year',
      'icon': Icons.menu_book_outlined,
      'semesters': [3, 4],
    },
    {
      'year': 'Third Year',
      'icon': Icons.laptop_mac_outlined,
      'semesters': [5, 6],
    },
    {
      'year': 'Fourth Year',
      'icon': Icons.history_edu_outlined,
      'semesters': [7, 8],
    },
  ];

  Future<void> _handleContinue(
    BuildContext context,
    WidgetRef ref,
    int selectedSemester,
  ) async {
    // 1. Sync selection with OnboardingController
    ref.read(onboardingControllerProvider.notifier).setSemester(selectedSemester);

    // 2. If part of onboarding PageView, advance to next step
    if (pageController != null && pageController!.hasClients) {
      pageController!.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
      return;
    }

    // 3. If used standalone, save semester directly to Firestore
    try {
      final authRepo = ref.read(authRepositoryProvider);
      final onboardingState = ref.read(onboardingControllerProvider);
      final uni = onboardingState.universityId;
      final course = onboardingState.courseId;

      if (uni != null && course != null) {
        await authRepo.updateUserAcademicProfile(
          universityId: uni,
          courseId: course,
          semester: selectedSemester,
          syllabusScheme: onboardingState.syllabusScheme ?? '2022',
        );
      }
    } catch (e) {
      debugPrint('Error updating semester: $e');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedSemester = ref.watch(selectedSemesterProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Color(0xFF1E293B),
          ),
          onPressed: () {
            if (pageController != null && pageController!.hasClients) {
              pageController!.previousPage(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOut,
              );
            } else {
              Navigator.of(context).maybePop();
            }
          },
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Top Fixed Section (Title & Subtitle)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
            child: Column(
              children: const [
                Text(
                  'Select Your Semester',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1E293B),
                    letterSpacing: -0.5,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Choose your current academic year and semester',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF64748B),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Middle Scrollable Section (Year Cards)
          Expanded(
            child: ListView.separated(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 8.0,
              ),
              itemCount: yearsData.length,
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final yearItem = yearsData[index];
                final yearName = yearItem['year'] as String;
                final icon = yearItem['icon'] as IconData;
                final semesters = yearItem['semesters'] as List<int>;

                return Container(
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16.0),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header Row: Year Title + Respective Icon
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            yearName,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1E293B),
                            ),
                          ),
                          Icon(
                            icon,
                            color: const Color(0xFF94A3B8),
                            size: 22,
                          ),
                        ],
                      ),

                      const SizedBox(height: 14),

                      // Semesters Row: Two expanded pills
                      Row(
                        children: [
                          Expanded(
                            child: _SemesterButton(
                              semester: semesters[0],
                              isSelected: selectedSemester == semesters[0],
                              onTap: () {
                                ref.read(selectedSemesterProvider.notifier).state =
                                    semesters[0];
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _SemesterButton(
                              semester: semesters[1],
                              isSelected: selectedSemester == semesters[1],
                              onTap: () {
                                ref.read(selectedSemesterProvider.notifier).state =
                                    semesters[1];
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // Bottom Fixed Section (Continue Button)
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(
                left: 20.0,
                right: 20.0,
                top: 16.0,
                bottom: 40.0,
              ),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: selectedSemester == null
                      ? null
                      : () => _handleContinue(
                            context,
                            ref,
                            selectedSemester,
                          ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4C6EF5),
                    disabledBackgroundColor: const Color(0xFFCBD5E1),
                    elevation: 0,
                    shape: const StadiumBorder(),
                  ),
                  child: const Text(
                    'Continue',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Semester pill button with animated selection style
class _SemesterButton extends StatelessWidget {
  final int semester;
  final bool isSelected;
  final VoidCallback onTap;

  const _SemesterButton({
    required this.semester,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        height: 48,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF4C6EF5) : const Color(0xFFE2E8F0),
          borderRadius: BorderRadius.circular(24.0),
        ),
        child: isSelected
            ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Semester $semester',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Icon(
                    Icons.check_circle,
                    color: Colors.white,
                    size: 16,
                  ),
                ],
              )
            : Text(
                'Semester $semester',
                style: const TextStyle(
                  color: Color(0xFF475569),
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
      ),
    );
  }
}
