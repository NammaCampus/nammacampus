import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

/// Reusable EmptyState Component complying strictly with NammaCampus UI OS tokens.
class EmptyState extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final Widget? actionButton;

  const EmptyState({
    super.key,
    this.title = 'No Data Found',
    this.description = 'There is currently no content available to display.',
    this.icon = Icons.inbox_outlined,
    this.actionButton,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.screenHorizontal,
          vertical: AppSpacing.medium,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: const BoxDecoration(
                color: AppColors.primaryLight,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Icon(
                  icon,
                  color: AppColors.textSecondary,
                  size: 28,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.medium),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTypography.sectionTitle.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: AppSpacing.defaultSpacing),
            Text(
              description,
              textAlign: TextAlign.center,
              maxLines: 3,
              style: AppTypography.supportingText.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            if (actionButton != null) ...[
              const SizedBox(height: AppSpacing.large),
              actionButton!,
            ],
          ],
        ),
      ),
    );
  }
}
