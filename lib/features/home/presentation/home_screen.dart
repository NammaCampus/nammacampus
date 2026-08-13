import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/components/loading_state.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../data/providers/data_providers.dart';
import '../providers/dynamic_subjects_provider.dart';
import 'widgets/subject_rectangular_card.dart';

/// Dynamic HomeScreen connected to real-time Firestore academic & subjects providers.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userProfileAsync = ref.watch(userProfileStreamProvider);
    final subjectsAsync = ref.watch(dynamicSubjectsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.only(
            left: AppSpacing.screenHorizontal,
            right: AppSpacing.screenHorizontal,
            top: AppSpacing.screenTop,
            bottom: AppSpacing.large,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Header Section (Greeting, Academic Info, Notification Bell, Avatar)
              userProfileAsync.when(
                loading: () => const LoadingState(itemCount: 1, itemHeight: 50),
                error: (error, stack) => _buildHeader(
                  context: context,
                  displayName: 'Student',
                  academicInfo: 'NammaCampus',
                  photoUrl: null,
                ),
                data: (profile) {
                  final name = profile?.displayName ??
                      (profile?.email.contains('@') == true
                          ? profile?.email.split('@').first
                          : 'Student') ??
                      'Student';
                  final uni = profile?.universityId ?? '';
                  final course = profile?.course ?? '';
                  final sem = profile?.semester != null && profile!.semester! > 0
                      ? '${profile.semester}th Semester'
                      : '';
                  final academicInfo = [uni, course, sem]
                      .where((s) => s.trim().isNotEmpty)
                      .join(' • ');

                  return _buildHeader(
                    context: context,
                    displayName: name,
                    academicInfo: academicInfo.isNotEmpty
                        ? academicInfo
                        : 'Academic Profile',
                    photoUrl: profile?.photoUrl,
                  );
                },
              ),

              const SizedBox(height: AppSpacing.defaultSpacing),

              // 2. Search Bar Section
              _buildSearchBar(),

              const SizedBox(height: AppSpacing.large),

              // 3. Your Subjects Section (Extracted dynamically via dynamicSubjectsProvider)
              _buildYourSubjectsHeader(),

              const SizedBox(height: AppSpacing.defaultSpacing),

              subjectsAsync.when(
                loading: () => _buildSubjectsShimmer(),
                error: (error, stack) => _buildEmptySubjectsMessage(),
                data: (subjects) => _buildSubjectsList(subjects, context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Header Section with Greeting, Academic Subtitle, Notification Bell, and Avatar
  Widget _buildHeader({
    required BuildContext context,
    required String displayName,
    required String academicInfo,
    required String? photoUrl,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Greeting & Academic Info
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hello, $displayName 👋',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.screenTitle.copyWith(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                academicInfo,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.supportingText.copyWith(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(width: AppSpacing.small),

        // Notification Bell Icon with Red Dot Indicator
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: AppColors.surface,
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.border.withAlpha(120),
                  width: 1,
                ),
              ),
              child: const Icon(
                Icons.notifications_outlined,
                color: AppColors.textPrimary,
                size: 22,
              ),
            ),
            Positioned(
              top: 4,
              right: 4,
              child: Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Color(0xFFEB5757),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(width: AppSpacing.small),

        // User Avatar Circle (Tapping switches bottom nav shell to Profile tab)
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              context.go('/profile');
            },
            borderRadius: BorderRadius.circular(21),
            child: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primaryLight,
                border: Border.all(
                  color: AppColors.primary.withAlpha(100),
                  width: 1.5,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(21),
                child: photoUrl != null && photoUrl.startsWith('http')
                    ? Image.network(
                        photoUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.person, color: AppColors.primary),
                      )
                    : const Icon(Icons.person, color: AppColors.primary, size: 24),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Search Bar with Trailing Blue Filter Button
  Widget _buildSearchBar() {
    return Row(
      children: [
        // Search Input Field
        Expanded(
          child: Container(
            height: 52,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.defaultSpacing,
            ),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppRadius.input),
              border: Border.all(
                color: AppColors.border.withAlpha(150),
                width: 1.0,
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.search_rounded,
                  color: AppColors.textSecondary,
                  size: 22,
                ),
                const SizedBox(width: AppSpacing.small),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search notes, subjects, units...',
                      hintStyle: AppTypography.supportingText.copyWith(
                        color: AppColors.textSecondary,
                        fontSize: 14,
                      ),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                      isDense: true,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(width: AppSpacing.defaultSpacing),

        // Blue Filter Button
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(AppRadius.input),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withAlpha(60),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: const Center(
            child: Icon(
              Icons.tune_rounded,
              color: Colors.white,
              size: 22,
            ),
          ),
        ),
      ],
    );
  }

  /// Section Header: "Your Subjects" & "View All"
  Widget _buildYourSubjectsHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Your Subjects',
          style: AppTypography.sectionTitle.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        Text(
          'View All',
          style: AppTypography.button.copyWith(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }

  /// Horizontal shimmer placeholder matching SubjectRectangularCard dimensions
  Widget _buildSubjectsShimmer() {
    return SizedBox(
      height: 72,
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: 3,
        separatorBuilder: (context, index) =>
            const SizedBox(width: AppSpacing.defaultSpacing),
        itemBuilder: (context, index) {
          return Container(
            width: 220,
            height: 72,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.defaultSpacing,
              vertical: AppSpacing.small,
            ),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppRadius.card),
              border: Border.all(
                color: AppColors.border.withAlpha(80),
                width: 1.0,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight.withAlpha(120),
                    borderRadius: BorderRadius.circular(AppRadius.chip),
                  ),
                ),
                const SizedBox(width: AppSpacing.defaultSpacing),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 110,
                        height: 14,
                        decoration: BoxDecoration(
                          color: AppColors.border.withAlpha(100),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        width: 60,
                        height: 10,
                        decoration: BoxDecoration(
                          color: AppColors.border.withAlpha(60),
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  /// Helper to render horizontal ListView.separated with SubjectRectangularCards
  Widget _buildSubjectsList(List<SubjectSummary> subjects, BuildContext context) {
    if (subjects.isEmpty) {
      return _buildEmptySubjectsMessage();
    }

    return SizedBox(
      height: 72,
      child: ListView.separated(
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: subjects.length,
        separatorBuilder: (context, index) =>
            const SizedBox(width: AppSpacing.defaultSpacing),
        itemBuilder: (context, index) {
          final subject = subjects[index];
          final targetParam = subject.subjectCode.isNotEmpty
              ? subject.subjectCode
              : subject.subjectName;

          return SubjectRectangularCard(
            subjectName: subject.subjectName,
            subjectCode: subject.subjectCode,
            onTap: () {
              context.push('/subject/${Uri.encodeComponent(targetParam)}');
            },
          );
        },
      ),
    );
  }

  /// Clean Empty State when no subjects exist for the semester
  Widget _buildEmptySubjectsMessage() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.large),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(
          color: AppColors.border.withAlpha(120),
          width: 1.0,
        ),
      ),
      child: Column(
        children: [
          Icon(
            Icons.menu_book_outlined,
            color: AppColors.textSecondary.withAlpha(150),
            size: 32,
          ),
          const SizedBox(height: AppSpacing.small),
          Text(
            'No subjects uploaded for this semester yet.',
            textAlign: TextAlign.center,
            style: AppTypography.supportingText.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
