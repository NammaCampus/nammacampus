import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_elevation.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../domain/models/resource_category.dart';
import '../../../../domain/models/resource_model.dart';

/// DocumentCard Widget displaying an ultra-minimal list tile for resources.
class DocumentCard extends StatelessWidget {
  final ResourceModel resource;
  final VoidCallback? onTap;

  const DocumentCard({
    super.key,
    required this.resource,
    this.onTap,
  });

  String _formatSizeAndType(int sizeInBytes) {
    final typeName = resource.category.displayName;
    if (sizeInBytes <= 0) return typeName;
    if (sizeInBytes < 1024 * 1024) {
      final kb = (sizeInBytes / 1024).toStringAsFixed(1);
      return '$kb KB • $typeName';
    }
    final mb = (sizeInBytes / (1024 * 1024)).toStringAsFixed(1);
    return '$mb MB • $typeName';
  }

  IconData _getIconForCategory(ResourceCategory category) {
    switch (category) {
      case ResourceCategory.syllabus:
        return Icons.menu_book_outlined;
      case ResourceCategory.note:
        return Icons.description_outlined;
      case ResourceCategory.pyq:
        return Icons.quiz_outlined;
      case ResourceCategory.assignment:
        return Icons.assignment_outlined;
      case ResourceCategory.record:
        return Icons.science_outlined;
      case ResourceCategory.all:
        return Icons.dashboard_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final subtitleText = _formatSizeAndType(resource.sizeInBytes);
    final iconData = _getIconForCategory(resource.category);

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
            debugPrint('Tapped document: ${resource.title} (${resource.fileUrl})');
            if (onTap != null) {
              onTap!();
            } else {
              context.push(
                '/pdf-viewer?url=${Uri.encodeComponent(resource.fileUrl)}&title=${Uri.encodeComponent(resource.title)}',
              );
            }
          },
          borderRadius: BorderRadius.circular(AppRadius.card),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.defaultSpacing),
            child: Row(
              children: [
                // Academic Category Icon
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight,
                    borderRadius: BorderRadius.circular(AppRadius.chip),
                    border: Border.all(
                      color: AppColors.primary.withAlpha(40),
                      width: 1,
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      iconData,
                      color: AppColors.primary,
                      size: 20,
                    ),
                  ),
                ),

                const SizedBox(width: AppSpacing.defaultSpacing),

                // Title & Subtitle Details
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
                      const SizedBox(height: 3),
                      Text(
                        subtitleText,
                        style: AppTypography.supportingText.copyWith(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: AppSpacing.small),

                // Trailing Chevron Icon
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
  }
}
