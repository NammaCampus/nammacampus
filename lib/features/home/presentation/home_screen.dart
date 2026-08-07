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
import '../../../domain/models/resource_model.dart';
import 'widgets/subject_rectangular_card.dart';

/// Complete HomeScreen implementation based exactly on the reference mockup image.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userProfileAsync = ref.watch(userProfileStreamProvider);
    final resourcesAsync = ref.watch(personalizedResourcesProvider);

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
              // 1. Header Section (Greeting, Academic Info, Notifications, Avatar)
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
                  final sem = profile?.semester != null
                      ? '${profile!.semester}th Semester'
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

              // 2. Search & Filter Bar Section
              _buildSearchBar(),

              const SizedBox(height: AppSpacing.defaultSpacing),

              // 3. Continue Reading Card (MVP - Hardcoded)
              _buildContinueReadingCard(),

              const SizedBox(height: AppSpacing.large),

              // 4. Your Subjects Section (Grouped dynamically from personalizedResourcesProvider)
              _buildYourSubjectsHeader(),

              const SizedBox(height: AppSpacing.defaultSpacing),

              resourcesAsync.when(
                loading: () => const LoadingState(itemCount: 1, itemHeight: 120),
                error: (error, stack) => _buildEmptySubjectsMessage(),
                data: (resources) {
                  return _buildGroupedSubjectsList(resources);
                },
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
                  color: Color(0xFFEB5757), // Red indicator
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

  /// Continue Reading Card (MVP - Hardcoded per reference mockup)
  Widget _buildContinueReadingCard() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.defaultSpacing),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(
          color: AppColors.primaryLight.withAlpha(220),
          width: 1.5,
        ),
        boxShadow: AppElevation.level1,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row: "Continue Reading" & 3-dot Options Icon
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Continue Reading',
                style: AppTypography.cardTitle.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
              const Icon(
                Icons.more_vert_rounded,
                color: AppColors.textSecondary,
                size: 20,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.defaultSpacing),

          // Content Row (Thumbnail Card + Reading Progress & Details)
          Row(
            children: [
              // Left Thumbnail Card Illustration
              Container(
                width: 110,
                height: 130,
                padding: const EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFEAF2FF), Color(0xFFD6E4FF)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(AppRadius.chip),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text(
                            'DBMS',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const Icon(
                          Icons.bookmark_outline_rounded,
                          color: AppColors.primary,
                          size: 16,
                        ),
                      ],
                    ),
                    const Text(
                      'Database\nManagement\nSystems',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E3A8A),
                        height: 1.2,
                      ),
                    ),
                    const Text(
                      'Unit 3',
                      style: TextStyle(
                        fontSize: 9,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha(200),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text(
                        '5th Sem',
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: AppSpacing.defaultSpacing),

              // Right Details & Progress
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'DBMS – Unit 3',
                      style: AppTypography.cardTitle.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Data Models',
                      style: AppTypography.supportingText.copyWith(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.defaultSpacing),

                    // Progress Bar (65%)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: 0.65,
                        minHeight: 6,
                        backgroundColor: AppColors.primaryLight,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 6),

                    Text(
                      '65% completed',
                      style: AppTypography.supportingText.copyWith(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                    Text(
                      'Last opened 2 hours ago',
                      style: AppTypography.supportingText.copyWith(
                        fontSize: 11,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.small),

                    // "Continue >" Action Button
                    Align(
                      alignment: Alignment.centerRight,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight,
                          borderRadius: AppRadius.pillRadius,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Continue',
                              style: AppTypography.button.copyWith(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primary,
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Icon(
                              Icons.chevron_right_rounded,
                              color: AppColors.primary,
                              size: 16,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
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

  /// Helper to extract subjects from personalizedResourcesProvider and render SubjectRectangularCards
  Widget _buildGroupedSubjectsList(List<ResourceModel> resources) {
    // Map distinct subjectName -> subjectCode from resources
    final Map<String, String> subjectsMap = {};
    for (final resource in resources) {
      final name = resource.subjectName.trim();
      if (name.isNotEmpty && !subjectsMap.containsKey(name)) {
        subjectsMap[name] = resource.subjectCode.trim();
      }
    }

    if (subjectsMap.isEmpty) {
      return _buildEmptySubjectsMessage();
    }

    final subjectList = subjectsMap.entries.toList();

    return SizedBox(
      height: 80,
      child: ListView.separated(
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: subjectList.length,
        separatorBuilder: (context, index) =>
            const SizedBox(width: AppSpacing.defaultSpacing),
        itemBuilder: (context, index) {
          final entry = subjectList[index];
          final subjectName = entry.key;
          final subjectCode = entry.value;

          return SubjectRectangularCard(
            subjectName: subjectName,
            subjectCode: subjectCode,
            onTap: () {
              final targetParam =
                  subjectCode.isNotEmpty ? subjectCode : subjectName;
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
            'No subjects found for your semester yet',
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
