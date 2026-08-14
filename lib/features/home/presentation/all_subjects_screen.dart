import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/components/empty_state.dart';
import '../../../core/components/error_state.dart';
import '../../../core/components/loading_state.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_elevation.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../providers/dynamic_subjects_provider.dart';

/// AllSubjectsScreen displaying a full vertical list of all user subjects for the active semester.
class AllSubjectsScreen extends ConsumerWidget {
  const AllSubjectsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final subjectsAsync = ref.watch(dynamicSubjectsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0.5,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
        title: Text(
          'All Subjects',
          style: AppTypography.screenTitle.copyWith(
            fontSize: 20,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: SafeArea(
        child: subjectsAsync.when(
          loading: () => const Padding(
            padding: EdgeInsets.all(AppSpacing.screenHorizontal),
            child: LoadingState(itemCount: 6, itemHeight: 74),
          ),
          error: (error, stack) => ErrorState(
            title: 'Failed to Load Subjects',
            description: 'Unable to retrieve subjects at this time.',
            onRetry: () => ref.refresh(dynamicSubjectsProvider),
          ),
          data: (subjects) {
            if (subjects.isEmpty) {
              return const EmptyState(
                icon: Icons.menu_book_outlined,
                title: 'No Subjects Found',
                description: 'No subjects are available for your current semester yet.',
              );
            }

            return ListView.separated(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.screenHorizontal,
                vertical: AppSpacing.defaultSpacing,
              ),
              itemCount: subjects.length,
              separatorBuilder: (context, index) =>
                  const SizedBox(height: AppSpacing.defaultSpacing),
              itemBuilder: (context, index) {
                final subject = subjects[index];
                final targetParam = subject.subjectCode.isNotEmpty
                    ? subject.subjectCode
                    : subject.subjectName;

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
                        context.push('/subject/${Uri.encodeComponent(targetParam)}');
                      },
                      borderRadius: BorderRadius.circular(AppRadius.card),
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.defaultSpacing),
                        child: Row(
                          children: [
                            // Academic Icon Box
                            Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: AppColors.primaryLight,
                                borderRadius: BorderRadius.circular(AppRadius.chip),
                                border: Border.all(
                                  color: AppColors.primary.withAlpha(40),
                                  width: 1,
                                ),
                              ),
                              child: const Center(
                                child: Icon(
                                  Icons.menu_book_outlined,
                                  color: AppColors.primary,
                                  size: 22,
                                ),
                              ),
                            ),

                            const SizedBox(width: AppSpacing.defaultSpacing),

                            // Subject Details
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    subject.subjectName,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTypography.cardTitle.copyWith(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                  if (subject.subjectCode.isNotEmpty) ...[
                                    const SizedBox(height: 3),
                                    Text(
                                      subject.subjectCode,
                                      style: AppTypography.supportingText.copyWith(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),

                            const SizedBox(width: AppSpacing.small),

                            // Trailing Arrow
                            const Icon(
                              Icons.chevron_right,
                              color: AppColors.textSecondary,
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
