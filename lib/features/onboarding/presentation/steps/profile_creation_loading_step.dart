import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../auth/data/auth_repository.dart';
import '../controllers/onboarding_controller.dart';

/// ProfileCreationLoadingStep showing a 2.5s animated progress ring, sequential checklist, and Firestore handoff.
class ProfileCreationLoadingStep extends ConsumerStatefulWidget {
  const ProfileCreationLoadingStep({super.key});

  @override
  ConsumerState<ProfileCreationLoadingStep> createState() =>
      _ProfileCreationLoadingStepState();
}

class _ProfileCreationLoadingStepState
    extends ConsumerState<ProfileCreationLoadingStep> {
  bool _hasStarted = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_hasStarted) {
        _hasStarted = true;
        _startProfileCreation();
      }
    });
  }

  Future<void> _startProfileCreation() async {
    try {
      final authRepo = ref.read(authRepositoryProvider);

      // Guarantees UI animation runs for at least 2.5 seconds alongside the Firestore write
      await Future.wait([
        ref.read(onboardingControllerProvider.notifier).completeProfile(authRepo),
        Future.delayed(const Duration(milliseconds: 2500)),
      ]);

      if (mounted) {
        ref.invalidate(currentUserProfileProvider);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Profile setup failed: ${e.toString()}'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.screenHorizontal,
              vertical: AppSpacing.screenTop,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: AppSpacing.medium),

                // Top Header Section
                Text(
                  'Setting up your\nprofile...',
                  textAlign: TextAlign.center,
                  style: AppTypography.screenTitle.copyWith(
                    color: AppColors.textPrimary,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: AppSpacing.small),
                Text(
                  'This will only take a few seconds.',
                  textAlign: TextAlign.center,
                  style: AppTypography.supportingText.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),

                const Spacer(),

                // Animated Circular Progress Ring with Percentage Text
                TweenAnimationBuilder<double>(
                  tween: Tween<double>(begin: 0.0, end: 1.0),
                  duration: const Duration(milliseconds: 2500),
                  builder: (context, value, child) {
                    final percentage = (value * 100).toInt();

                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Progress Ring Container
                        SizedBox(
                          width: 170,
                          height: 170,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              SizedBox(
                                width: 170,
                                height: 170,
                                child: CircularProgressIndicator(
                                  value: value,
                                  strokeWidth: 8.0,
                                  backgroundColor: const Color(0xFFE2E8F0),
                                  valueColor: const AlwaysStoppedAnimation<Color>(
                                    Color(0xFF4C6EF5),
                                  ),
                                  strokeCap: StrokeCap.round,
                                ),
                              ),
                              Text(
                                '$percentage%',
                                style: AppTypography.display.copyWith(
                                  fontSize: 36,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: AppSpacing.large),

                        // Sequential Animated Checklist Items
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.medium,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _ChecklistItem(
                                label: 'Validating university information',
                                isVisible: value >= 0.2,
                              ),
                              const SizedBox(height: AppSpacing.defaultSpacing),
                              _ChecklistItem(
                                label: 'Almost done!',
                                isVisible: value >= 0.5,
                              ),
                              const SizedBox(height: AppSpacing.defaultSpacing),
                              _ChecklistItem(
                                label: 'Finalizing your profile...',
                                isVisible: value >= 0.8,
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),

                const Spacer(),
                const SizedBox(height: AppSpacing.large),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Sequential Checklist Item with green checkmark and smooth fade animation
class _ChecklistItem extends StatelessWidget {
  final String label;
  final bool isVisible;

  const _ChecklistItem({
    required this.label,
    required this.isVisible,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOut,
      opacity: isVisible ? 1.0 : 0.0,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: const BoxDecoration(
              color: Color(0xFF27AE60),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check,
              color: Colors.white,
              size: 16,
            ),
          ),
          const SizedBox(width: AppSpacing.defaultSpacing),
          Flexible(
            child: Text(
              label,
              style: AppTypography.cardTitle.copyWith(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
