import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/components/empty_state.dart';
import '../../../../core/components/error_state.dart';
import '../../../../core/components/loading_state.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_elevation.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../controllers/onboarding_controller.dart';
import 'select_university_step.dart';

/// SelectCourseStep implementation driven 100% dynamically from Firestore DB data.
class SelectCourseStep extends ConsumerWidget {
  final PageController? pageController;

  const SelectCourseStep({
    super.key,
    this.pageController,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final onboardingState = ref.watch(onboardingControllerProvider);
    final universityId = onboardingState.universityId;
    final selectedCourse = onboardingState.courseId;
    final universitiesAsync = ref.watch(universitiesProvider);

    final bool isContinueEnabled =
        selectedCourse != null && selectedCourse.trim().isNotEmpty;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Navigation & Header Section
            Padding(
              padding: const EdgeInsets.only(
                left: AppSpacing.screenHorizontal,
                right: AppSpacing.screenHorizontal,
                top: AppSpacing.screenTop,
                bottom: AppSpacing.defaultSpacing,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Top Back Button Row
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back,
                          color: AppColors.textPrimary,
                        ),
                        onPressed: () {
                          if (pageController != null &&
                              pageController!.hasClients) {
                            pageController!.previousPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeOut,
                            );
                          }
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.small),

                  // Screen Title
                  Text(
                    'Select Your Course',
                    textAlign: TextAlign.center,
                    style: AppTypography.screenTitle.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.small),

                  // Subtitle
                  Text(
                    'Choose your course',
                    textAlign: TextAlign.center,
                    style: AppTypography.supportingText.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),

            // Main Content Area (Derived strictly & dynamically from Firestore DB)
            Expanded(
              child: universitiesAsync.when(
                loading: () => const Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.screenHorizontal,
                  ),
                  child: LoadingState(itemCount: 4, itemHeight: 68),
                ),
                error: (error, stack) => ErrorState(
                  title: 'Failed to Load Courses',
                  description:
                      'Unable to retrieve course list for the selected university.',
                  onRetry: () => ref.refresh(universitiesProvider),
                ),
                data: (universities) {
                  if (universities.isEmpty) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.screenHorizontal,
                      ),
                      child: LoadingState(itemCount: 4, itemHeight: 68),
                    );
                  }

                  // Target universityId from OnboardingController or default to top university
                  final targetUniversityId = (universityId != null && universityId.trim().isNotEmpty)
                      ? universityId
                      : universities.first.id;

                  final matchingUnis = universities.where(
                    (u) => u.id == targetUniversityId || u.universityId == targetUniversityId,
                  );

                  if (matchingUnis.isEmpty) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.screenHorizontal,
                      ),
                      child: LoadingState(itemCount: 4, itemHeight: 68),
                    );
                  }

                  final university = matchingUnis.first;
                  final coursesList = university.courses;

                  // Auto pre-select top course if available in DB and none currently selected
                  if (selectedCourse == null && coursesList.isNotEmpty) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      if (ref.read(onboardingControllerProvider).courseId == null) {
                        ref
                            .read(onboardingControllerProvider.notifier)
                            .setCourseId(coursesList.first);
                      }
                    });
                  }

                  if (coursesList.isEmpty) {
                    return EmptyState(
                      icon: Icons.menu_book_outlined,
                      title: 'No Courses Found',
                      description:
                          'No courses have been added to the database for ${university.name.isNotEmpty ? university.name : "this university"} yet.',
                    );
                  }

                  return ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.screenHorizontal,
                      vertical: AppSpacing.small,
                    ),
                    itemCount: coursesList.length,
                    itemBuilder: (context, index) {
                      final courseName = coursesList[index];
                      final isSelected = selectedCourse == courseName;

                      return Padding(
                        padding: const EdgeInsets.only(
                          bottom: AppSpacing.defaultSpacing,
                        ),
                        child: _CourseTile(
                          courseName: courseName,
                          isSelected: isSelected,
                          onTap: () {
                            ref
                                .read(onboardingControllerProvider.notifier)
                                .setCourseId(courseName);
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            // Pinned Bottom Action Button & Step Indicator inside SafeArea
            Padding(
              padding: const EdgeInsets.only(
                left: AppSpacing.screenHorizontal,
                right: AppSpacing.screenHorizontal,
                top: AppSpacing.defaultSpacing,
                bottom: AppSpacing.screenBottom,
              ),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: isContinueEnabled
                          ? () {
                              if (pageController != null &&
                                  pageController!.hasClients) {
                                pageController!.nextPage(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeOut,
                                );
                              }
                            }
                          : null,
                      style: ElevatedButton.styleFrom(
                        elevation: isContinueEnabled ? 2 : 0,
                        backgroundColor: AppColors.primary,
                        disabledBackgroundColor: AppColors.disabled,
                        shape: const RoundedRectangleBorder(
                          borderRadius: AppRadius.pillRadius,
                        ),
                      ),
                      child: Text(
                        'Continue',
                        style: AppTypography.button.copyWith(
                          color: isContinueEnabled
                              ? AppColors.surface
                              : AppColors.textDisabled,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: AppSpacing.defaultSpacing),

                  // Step Indicator Dots (Step 2 of 4)
                  const _StepIndicatorDots(currentStep: 1, totalSteps: 4),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Course List Tile with unified academic leading icon and selection styling
class _CourseTile extends StatelessWidget {
  final String courseName;
  final bool isSelected;
  final VoidCallback onTap;

  const _CourseTile({
    required this.courseName,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primaryLight : AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(
          color: isSelected ? AppColors.primary : AppColors.border,
          width: isSelected ? 2.0 : 1.0,
        ),
        boxShadow: isSelected ? AppElevation.level1 : AppElevation.level0,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.card),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.defaultSpacing),
            child: Row(
              children: [
                // Academic Icon Container
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.surface
                        : AppColors.primaryLight,
                    borderRadius: BorderRadius.circular(AppRadius.chip),
                    border: Border.all(
                      color: isSelected ? AppColors.primary : AppColors.border,
                      width: 1,
                    ),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.school_outlined,
                      color: AppColors.primary,
                      size: 22,
                    ),
                  ),
                ),

                const SizedBox(width: AppSpacing.defaultSpacing),

                // Course Title
                Expanded(
                  child: Text(
                    courseName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.cardTitle.copyWith(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.textPrimary,
                    ),
                  ),
                ),

                const SizedBox(width: AppSpacing.small),

                // Trailing Right Chevron
                Icon(
                  Icons.chevron_right,
                  color: isSelected
                      ? AppColors.primary
                      : AppColors.textSecondary,
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Step Indicator Dots Widget
class _StepIndicatorDots extends StatelessWidget {
  final int currentStep;
  final int totalSteps;

  const _StepIndicatorDots({
    required this.currentStep,
    required this.totalSteps,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(totalSteps, (index) {
        final bool isCurrent = index == currentStep;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: 4.0),
          width: isCurrent ? 8.0 : 6.0,
          height: isCurrent ? 8.0 : 6.0,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isCurrent
                ? AppColors.primary
                : AppColors.border,
          ),
        );
      }),
    );
  }
}
