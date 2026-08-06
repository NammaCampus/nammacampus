import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/components/app_search_bar.dart';
import '../../../../core/components/error_state.dart';
import '../../../../core/components/loading_state.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_elevation.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../domain/university_model.dart';
import '../controllers/onboarding_controller.dart';

/// Riverpod FutureProvider to fetch universities directly from Firestore collection 'universities'
final universitiesProvider =
    FutureProvider.autoDispose<List<UniversityModel>>((ref) async {
  final snapshot =
      await FirebaseFirestore.instance.collection('universities').get();

  return snapshot.docs
      .map((doc) => UniversityModel.fromFirestore(doc))
      .toList();
});

/// Riverpod StateProvider for local search query text
final universitySearchQueryProvider =
    StateProvider.autoDispose<String>((ref) => '');

/// SelectUniversityStep implementation matching the mockup image and ui_os design system tokens.
class SelectUniversityStep extends ConsumerWidget {
  final PageController? pageController;

  const SelectUniversityStep({
    super.key,
    this.pageController,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final universitiesAsync = ref.watch(universitiesProvider);
    final searchQuery = ref.watch(universitySearchQueryProvider);
    final onboardingState = ref.watch(onboardingControllerProvider);
    final selectedId = onboardingState.universityId;

    final bool isContinueEnabled =
        selectedId != null && selectedId.trim().isNotEmpty;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Header & SearchBar Section
            Padding(
              padding: const EdgeInsets.only(
                left: AppSpacing.screenHorizontal,
                right: AppSpacing.screenHorizontal,
                top: AppSpacing.screenTop,
                bottom: AppSpacing.defaultSpacing,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: AppSpacing.small),
                  Text(
                    'Select Your\nUniversity',
                    style: AppTypography.screenTitle.copyWith(
                      color: AppColors.textPrimary,
                      height: 1.15,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.small),
                  Text(
                    'Choose your institution',
                    style: AppTypography.supportingText.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.defaultSpacing),
                  AppSearchBar(
                    hintText: 'Search your institution',
                    initialValue: searchQuery,
                    onChanged: (query) {
                      ref
                          .read(universitySearchQueryProvider.notifier)
                          .state = query;
                    },
                  ),
                ],
              ),
            ),

            // Main Content Area (Async handling using LoadingState & ErrorState)
            universitiesAsync.when(
              loading: () => const Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.screenHorizontal,
                  ),
                  child: LoadingState(itemCount: 4, itemHeight: 68),
                ),
              ),
              error: (error, stack) => Expanded(
                child: ErrorState(
                  title: 'Failed to Load Universities',
                  description:
                      'Unable to connect to the server. Please try again.',
                  onRetry: () => ref.refresh(universitiesProvider),
                ),
              ),
              data: (universities) {
                // Local filtering
                final filteredList = universities.where((uni) {
                  return uni.name
                      .toLowerCase()
                      .contains(searchQuery.toLowerCase().trim());
                }).toList();

                // Auto pre-select the top (first) university if none is currently selected
                if (selectedId == null && filteredList.isNotEmpty) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (ref.read(onboardingControllerProvider).universityId == null) {
                      final firstUni = filteredList.first;
                      final targetId = firstUni.id.isNotEmpty
                          ? firstUni.id
                          : firstUni.universityId;
                      ref
                          .read(onboardingControllerProvider.notifier)
                          .setUniversityId(targetId);
                    }
                  });
                }

                if (filteredList.isEmpty) {
                  return Expanded(
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.medium),
                        child: Text(
                          searchQuery.isEmpty
                              ? 'No universities available.'
                              : 'No matching institution found for "$searchQuery".',
                          textAlign: TextAlign.center,
                          style: AppTypography.supportingText,
                        ),
                      ),
                    ),
                  );
                }

                return Expanded(
                  child: ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.screenHorizontal,
                      vertical: AppSpacing.small,
                    ),
                    itemCount: filteredList.length,
                    itemBuilder: (context, index) {
                      final university = filteredList[index];
                      final isSelected = selectedId == university.id ||
                          (selectedId != null &&
                              selectedId == university.universityId);

                      return Padding(
                        padding: const EdgeInsets.only(
                          bottom: AppSpacing.defaultSpacing,
                        ),
                        child: _UniversityTile(
                          university: university,
                          isSelected: isSelected,
                          onTap: () {
                            final targetId = university.id.isNotEmpty
                                ? university.id
                                : university.universityId;
                            ref
                                .read(onboardingControllerProvider.notifier)
                                .setUniversityId(targetId);
                          },
                        ),
                      );
                    },
                  ),
                );
              },
            ),

            // Pinned Bottom Action Button inside SafeArea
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

                  // Step Indicator Dots (Step 1 of 3)
                  const _StepIndicatorDots(currentStep: 0, totalSteps: 3),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// University List Tile with selection visual feedback and fallback logo rendering
class _UniversityTile extends StatelessWidget {
  final UniversityModel university;
  final bool isSelected;
  final VoidCallback onTap;

  const _UniversityTile({
    required this.university,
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
                // University Logo Image (or Fallback Avatar)
                _buildLogoAvatar(),
                const SizedBox(width: AppSpacing.defaultSpacing),

                // University Name
                Expanded(
                  child: Text(
                    university.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.cardTitle.copyWith(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.textPrimary,
                    ),
                  ),
                ),

                const SizedBox(width: AppSpacing.small),

                // Trailing Chevron Icon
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

  Widget _buildLogoAvatar() {
    final logo = university.logoUrl;
    if (logo.isNotEmpty && logo.startsWith('http')) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.small),
        child: Image.network(
          logo,
          width: 40,
          height: 40,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => _buildFallbackAvatar(),
        ),
      );
    }
    return _buildFallbackAvatar();
  }

  Widget _buildFallbackAvatar() {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: isSelected ? AppColors.surface : AppColors.primaryLight,
        shape: BoxShape.circle,
        border: Border.all(
          color: isSelected ? AppColors.primary : AppColors.border,
          width: 1,
        ),
      ),
      child: Center(
        child: Icon(
          Icons.account_balance_outlined,
          color: AppColors.primary,
          size: 20,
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
