import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_elevation.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../controllers/onboarding_controller.dart';

/// SelectSemesterStep implementation matching the reference mockup and ui_os design system tokens.
class SelectSemesterStep extends ConsumerWidget {
  final PageController? pageController;

  const SelectSemesterStep({
    super.key,
    this.pageController,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final onboardingState = ref.watch(onboardingControllerProvider);
    final selectedSemester = onboardingState.semester;
    final isLoading = onboardingState.isLoading;

    final bool isContinueEnabled = selectedSemester != null && !isLoading;

    // Auto pre-select Semester 1 if no semester is currently selected
    if (selectedSemester == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (ref.read(onboardingControllerProvider).semester == null) {
          ref.read(onboardingControllerProvider.notifier).setSemester(1);
        }
      });
    }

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
                        onPressed: isLoading
                            ? null
                            : () {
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
                    'Select Your Semester',
                    textAlign: TextAlign.center,
                    style: AppTypography.screenTitle.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.small),

                  // Subtitle
                  Text(
                    'Choose your current semester',
                    textAlign: TextAlign.center,
                    style: AppTypography.supportingText.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),

            // 3x3 Grid of Semester Selection Tiles (Semesters 1 through 8)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenHorizontal,
                  vertical: AppSpacing.small,
                ),
                child: GridView.builder(
                  physics: const BouncingScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: AppSpacing.defaultSpacing,
                    crossAxisSpacing: AppSpacing.defaultSpacing,
                    childAspectRatio: 1.0,
                  ),
                  itemCount: 8,
                  itemBuilder: (context, index) {
                    final semesterNum = index + 1;
                    final isSelected = selectedSemester == semesterNum;

                    return _SemesterTile(
                      semesterNum: semesterNum,
                      isSelected: isSelected,
                      onTap: isLoading
                          ? () {}
                          : () {
                              ref
                                  .read(onboardingControllerProvider.notifier)
                                  .setSemester(semesterNum);
                            },
                    );
                  },
                ),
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

                  // Step Indicator Dots (Step 3 of 3)
                  const _StepIndicatorDots(currentStep: 2, totalSteps: 3),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Semester Grid Tile with exact visual styling (Selected: Primary blue, Unselected: Light grey surface, no border)
class _SemesterTile extends StatelessWidget {
  final int semesterNum;
  final bool isSelected;
  final VoidCallback onTap;

  const _SemesterTile({
    required this.semesterNum,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary : AppColors.disabled,
        borderRadius: BorderRadius.circular(AppRadius.card),
        boxShadow: isSelected ? AppElevation.level1 : AppElevation.level0,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.card),
          child: Center(
            child: Text(
              '$semesterNum',
              style: AppTypography.sectionTitle.copyWith(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: isSelected
                    ? AppColors.surface
                    : AppColors.textPrimary,
              ),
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
