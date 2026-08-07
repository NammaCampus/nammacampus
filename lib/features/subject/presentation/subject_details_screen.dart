import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/components/empty_state.dart';
import '../../../../core/components/error_state.dart';
import '../../../../core/components/loading_state.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../domain/models/resource_category.dart';
import '../../../../domain/models/resource_model.dart';
import '../../home/providers/resource_providers.dart';
import '../providers/subject_filter_provider.dart';
import 'widgets/document_card.dart';

/// SubjectDetailsScreen displaying a unified feed with CustomScrollView and local Riverpod category filtering.
class SubjectDetailsScreen extends ConsumerWidget {
  final String subjectCode;

  const SubjectDetailsScreen({
    super.key,
    required this.subjectCode,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final resourcesAsync = ref.watch(subjectResourcesProvider(subjectCode));
    final selectedFilter = ref.watch(selectedCategoryFilterProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // 1. Pinned SliverAppBar displaying subject title / code
            SliverAppBar(
              pinned: true,
              floating: false,
              elevation: 0.5,
              backgroundColor: AppColors.surface,
              iconTheme: const IconThemeData(color: AppColors.textPrimary),
              title: Text(
                subjectCode,
                style: AppTypography.screenTitle.copyWith(
                  fontSize: 20,
                  color: AppColors.textPrimary,
                ),
              ),
            ),

            // 2. Filter Chips Section
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: AppSpacing.defaultSpacing,
                ),
                child: SizedBox(
                  height: 40,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.screenHorizontal,
                    ),
                    children: [
                      // 'All' Chip
                      ChoiceChip(
                        label: const Text('All'),
                        selected: selectedFilter == null,
                        selectedColor: AppColors.primary,
                        backgroundColor: AppColors.surface,
                        labelStyle: TextStyle(
                          color: selectedFilter == null
                              ? Colors.white
                              : AppColors.textSecondary,
                          fontWeight: selectedFilter == null
                              ? FontWeight.bold
                              : FontWeight.normal,
                          fontSize: 13,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadius.chip),
                          side: BorderSide(
                            color: selectedFilter == null
                                ? AppColors.primary
                                : AppColors.border.withAlpha(150),
                          ),
                        ),
                        onSelected: (bool selected) {
                          if (selected) {
                            ref
                                .read(selectedCategoryFilterProvider.notifier)
                                .state = null;
                          }
                        },
                      ),
                      const SizedBox(width: AppSpacing.small),

                      // Category Enum Chips
                      ...ResourceCategory.values.map((cat) {
                        final isSelected = selectedFilter == cat;
                        return Padding(
                          padding: const EdgeInsets.only(right: AppSpacing.small),
                          child: ChoiceChip(
                            label: Text(cat.displayName),
                            selected: isSelected,
                            selectedColor: AppColors.primary,
                            backgroundColor: AppColors.surface,
                            labelStyle: TextStyle(
                              color: isSelected
                                  ? Colors.white
                                  : AppColors.textSecondary,
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                              fontSize: 13,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(AppRadius.chip),
                              side: BorderSide(
                                color: isSelected
                                    ? AppColors.primary
                                    : AppColors.border.withAlpha(150),
                              ),
                            ),
                            onSelected: (bool selected) {
                              ref
                                  .read(selectedCategoryFilterProvider.notifier)
                                  .state = selected ? cat : null;
                            },
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ),

            // 3. Smart Feed List (SliverList / Async handling)
            resourcesAsync.when(
              loading: () => const SliverFillRemaining(
                child: Padding(
                  padding: EdgeInsets.all(AppSpacing.screenHorizontal),
                  child: LoadingState(itemCount: 5, itemHeight: 76),
                ),
              ),
              error: (error, stack) => SliverFillRemaining(
                child: ErrorState(
                  title: 'Failed to Load Resources',
                  description: 'Unable to connect to server. Please try again.',
                  onRetry: () => ref.refresh(subjectResourcesProvider(subjectCode)),
                ),
              ),
              data: (resources) {
                if (resources.isEmpty) {
                  return const SliverFillRemaining(
                    child: EmptyState(
                      icon: Icons.menu_book_outlined,
                      title: 'No Documents Found',
                      description:
                          'No study materials have been uploaded for this subject yet.',
                    ),
                  );
                }

                // If a specific filter is selected
                if (selectedFilter != null) {
                  final filtered = resources
                      .where((r) => r.category == selectedFilter)
                      .toList();

                  if (filtered.isEmpty) {
                    return SliverFillRemaining(
                      child: EmptyState(
                        icon: Icons.find_in_page_outlined,
                        title: 'No ${selectedFilter.displayName} Available',
                        description:
                            'There are no documents matching the selected filter.',
                      ),
                    );
                  }

                  return SliverPadding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.screenHorizontal,
                      vertical: AppSpacing.small,
                    ),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final resource = filtered[index];
                          return Padding(
                            padding: const EdgeInsets.only(
                              bottom: AppSpacing.defaultSpacing,
                            ),
                            child: DocumentCard(
                              resource: resource,
                              onTap: () {
                                context.push('/viewer', extra: {
                                  'title': resource.title,
                                  'url': resource.fileUrl,
                                });
                              },
                            ),
                          );
                        },
                        childCount: filtered.length,
                      ),
                    ),
                  );
                }

                // Filter is NULL ('All' state): Pin Syllabus item to top, group remaining items by category
                final syllabusItems = resources
                    .where((r) => r.category == ResourceCategory.syllabus)
                    .toList();
                final remainingItems = resources
                    .where((r) => r.category != ResourceCategory.syllabus)
                    .toList();

                // Group remaining items by category
                final Map<ResourceCategory, List<ResourceModel>> grouped = {};
                for (final item in remainingItems) {
                  grouped.putIfAbsent(item.category, () => []).add(item);
                }

                return SliverPadding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.screenHorizontal,
                    vertical: AppSpacing.small,
                  ),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        // 1. Pinned Syllabus Items at the very top
                        if (index < syllabusItems.length) {
                          final item = syllabusItems[index];
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (index == 0) _buildSectionHeader('📌 Syllabus'),
                              Padding(
                                padding: const EdgeInsets.only(
                                  bottom: AppSpacing.defaultSpacing,
                                ),
                                child: DocumentCard(
                                  resource: item,
                                  onTap: () {
                                    context.push('/viewer', extra: {
                                      'title': item.title,
                                      'url': item.fileUrl,
                                    });
                                  },
                                ),
                              ),
                            ],
                          );
                        }

                        // 2. Remaining Grouped Categories
                        int cursor = syllabusItems.length;
                        for (final entry in grouped.entries) {
                          final category = entry.key;
                          final items = entry.value;

                          if (index >= cursor && index < cursor + items.length) {
                            final itemIndex = index - cursor;
                            final item = items[itemIndex];

                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (itemIndex == 0)
                                  _buildSectionHeader(category.displayName),
                                Padding(
                                  padding: const EdgeInsets.only(
                                    bottom: AppSpacing.defaultSpacing,
                                  ),
                                  child: DocumentCard(
                                    resource: item,
                                    onTap: () {
                                      context.push('/viewer', extra: {
                                        'title': item.title,
                                        'url': item.fileUrl,
                                      });
                                    },
                                  ),
                                ),
                              ],
                            );
                          }
                          cursor += items.length;
                        }

                        return const SizedBox.shrink();
                      },
                      childCount: syllabusItems.length + remainingItems.length,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(
        top: AppSpacing.small,
        bottom: AppSpacing.defaultSpacing,
      ),
      child: Text(
        title,
        style: AppTypography.sectionTitle.copyWith(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }
}
