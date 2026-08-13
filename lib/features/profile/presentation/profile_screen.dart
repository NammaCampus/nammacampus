import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/components/loading_state.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_elevation.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/firestore_seeder.dart';
import '../providers/user_profile_provider.dart';

/// ProfileScreen displaying user avatar, name, email, academic info card, and action buttons.
class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  bool _isSeeding = false;

  Future<void> _handleSeedFirestore() async {
    if (_isSeeding) return;

    setState(() {
      _isSeeding = true;
    });

    try {
      await seedFirestoreData();
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: const [
              Icon(Icons.check_circle, color: Colors.white),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Database Seeded Successfully!',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          backgroundColor: Colors.green.shade700,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 4),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.error_outline, color: Colors.white),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Seeding Failed: ${e.toString()}',
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
          backgroundColor: Colors.red.shade700,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 5),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSeeding = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final userAsync = ref.watch(userProfileStreamProvider);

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
        child: userAsync.when(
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
            final university = (profile?.universityId?.trim().isNotEmpty == true)
                ? profile!.universityId!
                : 'Not set';
            final courseId = (profile?.courseId?.trim().isNotEmpty == true)
                ? profile!.courseId!
                : (profile?.course?.trim().isNotEmpty == true
                    ? profile!.course!
                    : 'Not set');
            final scheme = (profile?.syllabusScheme?.trim().isNotEmpty == true)
                ? profile!.syllabusScheme!
                : '2022';
            final semester = profile?.semester != null && profile!.semester! > 0
                ? '${profile.semester}th Semester'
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
                        value: courseId,
                      ),
                      const Divider(color: AppColors.divider, height: 24),
                      _buildInfoRow(
                        icon: Icons.layers_outlined,
                        label: 'Syllabus Scheme',
                        value: scheme,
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

                // DEV ONLY - Firestore Database Seeder Button (kDebugMode only)
                if (kDebugMode) ...[
                  const SizedBox(height: AppSpacing.defaultSpacing),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton.icon(
                      onPressed: _isSeeding ? null : _handleSeedFirestore,
                      icon: _isSeeding
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Icon(Icons.cloud_upload_outlined, color: Colors.white),
                      label: Text(
                        _isSeeding
                            ? 'SEEDING FIRESTORE...'
                            : 'SEED FIRESTORE DATA (DEV ONLY)',
                        style: AppTypography.button.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        elevation: 2,
                        backgroundColor: Colors.deepOrange.shade700,
                        disabledBackgroundColor: Colors.deepOrange.shade300,
                        shape: const RoundedRectangleBorder(
                          borderRadius: AppRadius.pillRadius,
                        ),
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.large),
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
