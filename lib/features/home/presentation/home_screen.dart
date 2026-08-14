import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/components/loading_state.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../data/providers/data_providers.dart';
import '../../profile/presentation/widgets/dpdp_phone_modal.dart';
import '../../subject/presentation/widgets/document_card.dart';
import '../providers/dynamic_subjects_provider.dart';
import '../providers/filtered_resources_provider.dart';
import '../providers/search_filter_provider.dart';
import 'widgets/search_and_filter_bar.dart';
import 'widgets/subject_rectangular_card.dart';

/// Dynamic HomeScreen with binary UI state: Default (Your Subjects) vs Active Search (Filtered Resources).
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen>
    with AutomaticKeepAliveClientMixin {
  bool _hasCheckedPhone = false;

  @override
  bool get wantKeepAlive => true;

  void _checkAndPromptPhoneModal() {
    if (_hasCheckedPhone) return;

    final user = ref.read(userProfileStreamProvider).valueOrNull;
    if (user != null) {
      _hasCheckedPhone = true;
      final phone = user.phone ?? user.phoneNumber;
      if (phone == null || phone.trim().isEmpty) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            showDialog(
              context: context,
              barrierDismissible: true,
              builder: (dialogContext) => const DpdpPhoneModal(),
            );
          }
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    ref.listen(userProfileStreamProvider, (previous, next) {
      if (!_hasCheckedPhone && next.hasValue && next.value != null) {
        _checkAndPromptPhoneModal();
      }
    });

    final userProfileAsync = ref.watch(userProfileStreamProvider);
    final subjectsAsync = ref.watch(dynamicSubjectsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: SafeArea(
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
                // 1. Header Section (Greeting, Academic Info, Avatar)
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

                // 2. Search Bar with Action Button
                const SearchAndFilterBar(),

                const SizedBox(height: AppSpacing.large),

                // 3. Conditional Search State Area (Binary UI State)
                Consumer(
                  builder: (context, ref, child) {
                    final searchQuery = ref.watch(searchQueryProvider);
                    final isSearching = searchQuery.trim().isNotEmpty;

                    if (!isSearching) {
                      // Default State (Query is empty): Return ONLY 'Your Subjects' header and its horizontal list.
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildYourSubjectsHeader(context),
                          const SizedBox(height: AppSpacing.defaultSpacing),
                          subjectsAsync.when(
                            loading: () => _buildSubjectsShimmer(),
                            error: (error, stack) => _buildEmptySubjectsMessage(),
                            data: (subjects) =>
                                _buildSubjectsList(subjects, context),
                          ),
                        ],
                      );
                    }

                    // Active Search State (Query is NOT empty): Hide 'Your Subjects' section entirely. Replace with ListView of filteredResources.
                    final filteredResources = ref.watch(filteredResourcesProvider);

                    if (filteredResources.isEmpty) {
                      return _buildEmptySearchMessage(searchQuery);
                    }

                    return ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: filteredResources.length,
                      itemBuilder: (context, index) {
                        final resource = filteredResources[index];
                        return Padding(
                          padding: const EdgeInsets.only(
                            bottom: AppSpacing.defaultSpacing,
                          ),
                          child: DocumentCard(
                            resource: resource,
                            onTap: () {
                              ref.read(searchQueryProvider.notifier).state = '';
                              context.push(
                                '/pdf-viewer?url=${Uri.encodeComponent(resource.fileUrl)}&title=${Uri.encodeComponent(resource.title)}',
                              );
                            },
                          ),
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Header Section with Greeting, Academic Subtitle, and Avatar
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
                    ? CachedNetworkImage(
                        imageUrl: photoUrl,
                        fit: BoxFit.cover,
                        placeholder: (context, url) =>
                            Container(color: Colors.grey[200]),
                        errorWidget: (context, url, error) => const Icon(
                          Icons.broken_image,
                          color: AppColors.primary,
                          size: 20,
                        ),
                      )
                    : const Icon(Icons.person, color: AppColors.primary, size: 24),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Section Header: "Your Subjects" & "View All"
  Widget _buildYourSubjectsHeader(BuildContext context) {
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
        GestureDetector(
          onTap: () {
            context.push('/all-subjects');
          },
          child: Text(
            'View All',
            style: AppTypography.button.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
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

  /// Clean Empty State when search returns no matching resources
  Widget _buildEmptySearchMessage(String query) {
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
            Icons.search_off_rounded,
            color: AppColors.textSecondary.withAlpha(150),
            size: 36,
          ),
          const SizedBox(height: AppSpacing.small),
          Text(
            'No study materials match "$query"',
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
