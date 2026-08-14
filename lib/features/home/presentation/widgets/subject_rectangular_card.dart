import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_elevation.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';

/// SubjectRectangularCard Widget displaying a horizontal rectangular card layout
/// optimized for long subject names without note counts.
class SubjectRectangularCard extends StatelessWidget {
  final String subjectName;
  final String subjectCode;
  final VoidCallback onTap;

  const SubjectRectangularCard({
    super.key,
    required this.subjectName,
    required this.subjectCode,
    required this.onTap,
  });

  IconData _getIconForSubject(String code, String name) {
    final combined = '${code.toLowerCase()} ${name.toLowerCase()}';
    if (combined.contains('dbms') || combined.contains('database')) {
      return Icons.storage_rounded;
    } else if (combined.contains('os') || combined.contains('operating')) {
      return Icons.desktop_windows_rounded;
    } else if (combined.contains('network') || combined.contains('cn')) {
      return Icons.hub_rounded;
    } else if (combined.contains('java') || combined.contains('code')) {
      return Icons.code_rounded;
    } else if (combined.contains('math') || combined.contains('mat')) {
      return Icons.functions_rounded;
    }
    return Icons.menu_book_rounded;
  }

  @override
  Widget build(BuildContext context) {
    final iconData = _getIconForSubject(subjectCode, subjectName);

    return Tooltip(
      message: subjectName,
      waitDuration: const Duration(milliseconds: 500),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.card),
          child: Container(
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
                color: AppColors.border.withAlpha(120),
                width: 1.0,
              ),
              boxShadow: AppElevation.level0,
            ),
            child: Row(
              children: [
                // Left Icon Box
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight,
                    borderRadius: BorderRadius.circular(AppRadius.chip),
                    border: Border.all(
                      color: AppColors.primary.withAlpha(40),
                      width: 1.0,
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

                // Right Text Content (Subject Name & Subject Code)
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        subjectName,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.cardTitle.copyWith(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                          height: 1.2,
                        ),
                      ),
                      if (subjectCode.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          subjectCode,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.supportingText.copyWith(
                            fontSize: 11,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
