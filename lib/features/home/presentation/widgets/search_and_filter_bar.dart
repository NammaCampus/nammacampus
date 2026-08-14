import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../providers/search_filter_provider.dart';

/// Available filter categories for the local search and filter engine
const List<String> kResourceFilterCategories = [
  'All',
  'Notes',
  'Previous Year Papers',
  'Syllabus',
  'Assignments',
  'Lab Records',
];

/// Premium Search and Filter Bar Widget connected to Riverpod state
class SearchAndFilterBar extends ConsumerStatefulWidget {
  const SearchAndFilterBar({super.key});

  @override
  ConsumerState<SearchAndFilterBar> createState() => _SearchAndFilterBarState();
}

class _SearchAndFilterBarState extends ConsumerState<SearchAndFilterBar> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    final initialQuery = ref.read(searchQueryProvider);
    _controller = TextEditingController(text: initialQuery);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentQuery = ref.watch(searchQueryProvider);
    final selectedFilter = ref.watch(selectedFilterProvider);

    // Keep controller in sync if query was updated externally
    if (_controller.text != currentQuery) {
      _controller.value = _controller.value.copyWith(
        text: currentQuery,
        selection: TextSelection.collapsed(offset: currentQuery.length),
      );
    }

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
                    controller: _controller,
                    onChanged: (value) {
                      ref.read(searchQueryProvider.notifier).state = value;
                    },
                    style: AppTypography.body.copyWith(
                      color: AppColors.textPrimary,
                      fontSize: 14,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Search notes, subjects, units...',
                      hintStyle: AppTypography.supportingText.copyWith(
                        color: AppColors.textSecondary,
                        fontSize: 14,
                      ),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 14),
                      isDense: true,
                      suffixIcon: currentQuery.isEmpty
                          ? null
                          : IconButton(
                              icon: const Icon(
                                Icons.clear,
                                color: AppColors.textSecondary,
                                size: 18,
                              ),
                              onPressed: () {
                                _controller.clear();
                                ref.read(searchQueryProvider.notifier).state = '';
                              },
                            ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(width: AppSpacing.defaultSpacing),

        // Blue Filter Button with PopupMenuButton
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
          child: Theme(
            data: Theme.of(context).copyWith(
              cardColor: AppColors.surface,
            ),
            child: PopupMenuButton<String>(
              icon: const Icon(
                Icons.tune_rounded,
                color: Colors.white,
                size: 22,
              ),
              tooltip: 'Filter Categories',
              offset: const Offset(0, 56),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.card),
                side: BorderSide(
                  color: AppColors.border.withAlpha(150),
                ),
              ),
              color: AppColors.surface,
              initialValue: selectedFilter,
              onSelected: (category) {
                ref.read(selectedFilterProvider.notifier).state = category;
              },
              itemBuilder: (context) {
                return kResourceFilterCategories.map((category) {
                  final isSelected =
                      selectedFilter.toLowerCase() == category.toLowerCase();
                  return PopupMenuItem<String>(
                    value: category,
                    child: Row(
                      children: [
                        Icon(
                          isSelected
                              ? Icons.check_circle_rounded
                              : Icons.radio_button_unchecked_rounded,
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.textSecondary,
                          size: 18,
                        ),
                        const SizedBox(width: AppSpacing.small),
                        Text(
                          category,
                          style: AppTypography.body.copyWith(
                            color: isSelected
                                ? AppColors.primary
                                : AppColors.textPrimary,
                            fontWeight: isSelected
                                ? FontWeight.w700
                                : FontWeight.normal,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList();
              },
            ),
          ),
        ),
      ],
    );
  }
}
