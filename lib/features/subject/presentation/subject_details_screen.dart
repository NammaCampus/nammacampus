import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/components/empty_state.dart';
import '../../../../core/components/error_state.dart';
import '../../../../core/components/loading_state.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_elevation.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../data/providers/data_providers.dart';
import '../../../../domain/models/resource_model.dart';

/// SubjectDetailsScreen displaying automated 4-tab categorized content for a specific subject.
class SubjectDetailsScreen extends ConsumerWidget {
  final String subjectName;

  const SubjectDetailsScreen({
    super.key,
    required this.subjectName,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final resourcesAsync = ref.watch(personalizedResourcesProvider);

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.surface,
          elevation: 0.5,
          scrolledUnderElevation: 1,
          iconTheme: const IconThemeData(color: AppColors.textPrimary),
          title: Text(
            subjectName,
            style: AppTypography.screenTitle.copyWith(
              fontSize: 20,
              color: AppColors.textPrimary,
            ),
          ),
          bottom: TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            indicatorColor: AppColors.primary,
            indicatorWeight: 3.0,
            labelColor: AppColors.primary,
            unselectedLabelColor: AppColors.textSecondary,
            labelStyle: AppTypography.button.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
            unselectedLabelStyle: AppTypography.button.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
            tabs: const [
              Tab(text: 'Notes'),
              Tab(text: 'Question Papers'),
              Tab(text: 'Assignments'),
              Tab(text: 'Syllabus'),
            ],
          ),
        ),
        body: resourcesAsync.when(
          loading: () => const Padding(
            padding: EdgeInsets.all(AppSpacing.screenHorizontal),
            child: LoadingState(itemCount: 5, itemHeight: 76),
          ),
          error: (error, stack) => ErrorState(
            title: 'Failed to Load Resources',
            description: 'Unable to connect to server. Please try again.',
            onRetry: () => ref.refresh(personalizedResourcesProvider),
          ),
          data: (resources) {
            // Filter resources by matching subjectName
            final subjectResources = resources.where((r) {
              return r.subjectName.trim().toLowerCase() ==
                  subjectName.trim().toLowerCase();
            }).toList();

            // Filter into 4 category lists by fileType
            final notes = subjectResources.where((r) {
              final type = r.fileType.trim().toLowerCase();
              return type == 'notes' || type == 'pdf' || type.isEmpty;
            }).toList();

            final papers = subjectResources.where((r) {
              final type = r.fileType.trim().toLowerCase();
              return type == 'pyq' || type == 'paper' || type == 'question_paper';
            }).toList();

            final assignments = subjectResources.where((r) {
              final type = r.fileType.trim().toLowerCase();
              return type == 'assignment' || type == 'assignments';
            }).toList();

            final syllabus = subjectResources.where((r) {
              final type = r.fileType.trim().toLowerCase();
              return type == 'syllabus';
            }).toList();

            return TabBarView(
              children: [
                _CategoryListView(
                  categoryName: 'Notes',
                  items: notes,
                  fallbackIcon: Icons.description_outlined,
                  subjectName: subjectName,
                ),
                _CategoryListView(
                  categoryName: 'Question Papers',
                  items: papers,
                  fallbackIcon: Icons.quiz_outlined,
                  subjectName: subjectName,
                ),
                _CategoryListView(
                  categoryName: 'Assignments',
                  items: assignments,
                  fallbackIcon: Icons.assignment_outlined,
                  subjectName: subjectName,
                ),
                _CategoryListView(
                  categoryName: 'Syllabus',
                  items: syllabus,
                  fallbackIcon: Icons.menu_book_outlined,
                  subjectName: subjectName,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Category ListView displaying resource cards or an EmptyState if empty
class _CategoryListView extends StatelessWidget {
  final String categoryName;
  final List<ResourceModel> items;
  final IconData fallbackIcon;
  final String subjectName;

  const _CategoryListView({
    required this.categoryName,
    required this.items,
    required this.fallbackIcon,
    required this.subjectName,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return EmptyState(
        icon: fallbackIcon,
        title: 'No $categoryName Uploaded Yet',
        description:
            'No $categoryName documents have been uploaded for $subjectName yet.',
      );
    }

    return ListView.separated(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.screenHorizontal,
        vertical: AppSpacing.defaultSpacing,
      ),
      itemCount: items.length,
      separatorBuilder: (context, index) =>
          const SizedBox(height: AppSpacing.defaultSpacing),
      itemBuilder: (context, index) {
        final resource = items[index];
        return _ResourceTile(resource: resource);
      },
    );
  }
}

/// Reusable resource tile displaying title, type icon, date, and chevron
class _ResourceTile extends StatelessWidget {
  final ResourceModel resource;

  const _ResourceTile({required this.resource});

  IconData _getIconForFileType(String fileType) {
    final type = fileType.trim().toLowerCase();
    if (type == 'pyq' || type == 'paper' || type == 'question_paper') {
      return Icons.quiz_outlined;
    } else if (type == 'assignment' || type == 'assignments') {
      return Icons.assignment_outlined;
    } else if (type == 'syllabus') {
      return Icons.menu_book_outlined;
    }
    return Icons.description_outlined;
  }

  String _formatDate(DateTime? date) {
    if (date == null) return '';
    return 'Added on ${date.day}/${date.month}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final iconData = _getIconForFileType(resource.fileType);
    final dateString = _formatDate(resource.createdAt);

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(
          color: AppColors.border.withAlpha(120),
          width: 1.0,
        ),
        boxShadow: AppElevation.level0,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            context.push('/viewer', extra: {
              'title': resource.title,
              'url': resource.cdnUrl,
            });
          },
          borderRadius: BorderRadius.circular(AppRadius.card),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.defaultSpacing),
            child: Row(
              children: [
                // Academic File Type Icon Container
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight,
                    borderRadius: BorderRadius.circular(AppRadius.chip),
                    border: Border.all(
                      color: AppColors.primary.withAlpha(50),
                      width: 1,
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      iconData,
                      color: AppColors.primary,
                      size: 22,
                    ),
                  ),
                ),

                const SizedBox(width: AppSpacing.defaultSpacing),

                // Resource Title & Date Subtitle
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        resource.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.cardTitle.copyWith(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      if (dateString.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          dateString,
                          style: AppTypography.supportingText.copyWith(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),

                const SizedBox(width: AppSpacing.small),

                // Trailing Chevron Icon
                const Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.textSecondary,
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
