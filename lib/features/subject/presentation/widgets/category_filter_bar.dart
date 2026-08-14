import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../domain/models/resource_category.dart';
import '../../providers/selected_category_provider.dart';
import '../../providers/subject_categories_provider.dart';

/// Horizontal scrollable category filter bar with 'Notes' strictly as the first option.
class CategoryFilterBar extends ConsumerWidget {
  final String subjectCode;

  const CategoryFilterBar({
    super.key,
    required this.subjectCode,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(dynamicSubjectCategoriesProvider(subjectCode));
    final selectedCategory = ref.watch(selectedSubjectCategoryProvider(subjectCode));

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.screenHorizontal,
      ),
      child: Row(
        children: categories.map((category) {
          final isSelected = selectedCategory == category;

          return Padding(
            padding: const EdgeInsets.only(right: AppSpacing.small),
            child: ChoiceChip(
              label: Text(category.displayName),
              selected: isSelected,
              selectedColor: AppColors.primary,
              backgroundColor: AppColors.surface,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : AppColors.textSecondary,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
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
                if (selected) {
                  ref
                      .read(selectedSubjectCategoryProvider(subjectCode).notifier)
                      .state = category;
                }
              },
            ),
          );
        }).toList(),
      ),
    );
  }
}
