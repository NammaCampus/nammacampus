import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/components/loading_state.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_elevation.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../data/providers/data_providers.dart';

/// ProfileScreen displaying user avatar, name, email, academic info card, and action buttons.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userProfileAsync = ref.watch(userProfileStreamProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0.5,
        title: Text(
          'Profile',
          style: AppTypography.screenTitle.copyWith(
            fontSize: 20,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: SafeArea(
        child: userProfileAsync.when(
          loading: () => const Padding(
            padding: EdgeInsets.all(AppSpacing.screenHorizontal),
            child: LoadingState(itemCount: 4, itemHeight: 70),
          ),
          error: (error, stack) => Center(
            child: Text(
              'Failed to load profile.',
              style: AppTypography.supportingText,
            ),
          ),
          data: (profile) {
            final displayName = profile?.displayName ??
                (profile?.email.contains('@') == true
                    ? profile?.email.split('@').first
                    : 'Student') ??
                'Student';
            final email = profile?.email ?? 'No email available';
            final photoUrl = profile?.photoUrl;
            final university = profile?.universityId?.trim().isNotEmpty == true
                ? profile!.universityId!
                : 'Not set';
            final course = profile?.course?.trim().isNotEmpty == true
                ? profile!.course!
                : 'Not set';
            final semester = profile?.semester != null
                ? '${profile!.semester}th Semester'
                : 'Not set';

            return ListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.screenHorizontal,
                vertical: AppSpacing.screenTop,
              ),
              children: [
                // Header Avatar & User Info
                Center(
                  child: Column(
                    children: [
                      Container(
                        width: 88,
                        height: 88,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primaryLight,
                          border: Border.all(
                            color: AppColors.primary.withAlpha(100),
                            width: 2.0,
                          ),
                          boxShadow: AppElevation.level1,
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(44),
                          child: photoUrl != null && photoUrl.startsWith('http')
                              ? Image.network(
                                  photoUrl,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) =>
                                      const Icon(
                                    Icons.person,
                                    color: AppColors.primary,
                                    size: 44,
                                  ),
                                )
                              : const Icon(
                                  Icons.person,
                                  color: AppColors.primary,
                                  size: 44,
                                ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.defaultSpacing),
                      Text(
                        displayName,
                        style: AppTypography.screenTitle.copyWith(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        email,
                        style: AppTypography.supportingText.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.large),

                // Academic Information Card
                Text(
                  'Academic Profile',
                  style: AppTypography.sectionTitle.copyWith(
                    fontSize: 16,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: AppSpacing.small),

                Container(
                  padding: const EdgeInsets.all(AppSpacing.defaultSpacing),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(AppRadius.card),
                    border: Border.all(
                      color: AppColors.border.withAlpha(120),
                      width: 1.0,
                    ),
                    boxShadow: AppElevation.level0,
                  ),
                  child: Column(
                    children: [
                      _buildInfoRow(
                        icon: Icons.account_balance_outlined,
                        label: 'University',
                        value: university,
                      ),
                      const Divider(color: AppColors.divider, height: 24),
                      _buildInfoRow(
                        icon: Icons.school_outlined,
                        label: 'Course',
                        value: course,
                      ),
                      const Divider(color: AppColors.divider, height: 24),
                      _buildInfoRow(
                        icon: Icons.grid_view_rounded,
                        label: 'Semester',
                        value: semester,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.large),

                // Action Buttons
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () {
                      context.push('/edit-profile');
                    },
                    style: ElevatedButton.styleFrom(
                      elevation: 2,
                      backgroundColor: AppColors.primary,
                      shape: const RoundedRectangleBorder(
                        borderRadius: AppRadius.pillRadius,
                      ),
                    ),
                    child: Text(
                      'Edit Profile',
                      style: AppTypography.button.copyWith(
                        color: AppColors.surface,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: AppSpacing.defaultSpacing),

                // Sign Out Button Placeholder
                Center(
                  child: TextButton(
                    onPressed: () {
                      debugPrint('Sign out clicked');
                    },
                    child: Text(
                      'Sign Out',
                      style: AppTypography.button.copyWith(
                        color: AppColors.error,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: const BoxDecoration(
            color: AppColors.primaryLight,
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: AppColors.primary,
            size: 18,
          ),
        ),
        const SizedBox(width: AppSpacing.defaultSpacing),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTypography.supportingText.copyWith(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: AppTypography.cardTitle.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
