import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/providers/data_providers.dart';
import '../../domain/models/university_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_elevation.dart';
import '../theme/app_radius.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

/// SearchableUniversityPicker Widget using Flutter Autocomplete
/// and cached universitiesProvider.
class SearchableUniversityPicker extends ConsumerWidget {
  final UniversityModel? selectedUniversity;
  final ValueChanged<UniversityModel> onSelected;
  final String? initialUniversityId;

  const SearchableUniversityPicker({
    super.key,
    this.selectedUniversity,
    required this.onSelected,
    this.initialUniversityId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final universitiesAsync = ref.watch(universitiesProvider);

    return universitiesAsync.when(
      loading: () => TextFormField(
        enabled: false,
        decoration: InputDecoration(
          prefixIcon: const Icon(
            Icons.account_balance_outlined,
            color: AppColors.textSecondary,
            size: 20,
          ),
          suffixIcon: const Padding(
            padding: EdgeInsets.all(12.0),
            child: SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: AppColors.primary,
              ),
            ),
          ),
          hintText: 'Loading universities...',
          hintStyle: AppTypography.supportingText.copyWith(
            color: AppColors.textSecondary,
          ),
          filled: true,
          fillColor: AppColors.surface,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.defaultSpacing,
            vertical: 16,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppRadius.input),
            borderSide: BorderSide(
              color: AppColors.border.withAlpha(150),
              width: 1,
            ),
          ),
        ),
      ),
      error: (error, stack) => TextFormField(
        enabled: false,
        decoration: InputDecoration(
          prefixIcon: const Icon(
            Icons.error_outline,
            color: AppColors.error,
            size: 20,
          ),
          hintText: 'Failed to load universities',
          hintStyle: AppTypography.supportingText.copyWith(
            color: AppColors.error,
          ),
          filled: true,
          fillColor: AppColors.surface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppRadius.input),
            borderSide: const BorderSide(
              color: AppColors.error,
              width: 1,
            ),
          ),
        ),
      ),
      data: (universities) {
        // Determine initial text value from selectedUniversity or initialUniversityId
        String initialText = '';
        if (selectedUniversity != null) {
          initialText = selectedUniversity!.name;
        } else if (initialUniversityId != null && initialUniversityId!.isNotEmpty) {
          final match = universities.firstWhere(
            (u) =>
                u.id == initialUniversityId ||
                u.universityId == initialUniversityId,
            orElse: () => const UniversityModel(),
          );
          if (match.name.isNotEmpty) {
            initialText = match.name;
          }
        }

        return Autocomplete<UniversityModel>(
          initialValue: TextEditingValue(text: initialText),
          displayStringForOption: (UniversityModel u) => u.name,
          optionsBuilder: (TextEditingValue textEditingValue) {
            if (textEditingValue.text.trim().isEmpty) {
              return universities;
            }
            final query = textEditingValue.text.toLowerCase().trim();
            return universities.where((u) {
              return u.name.toLowerCase().contains(query) ||
                  u.id.toLowerCase().contains(query) ||
                  u.universityId.toLowerCase().contains(query);
            });
          },
          onSelected: (UniversityModel university) {
            onSelected(university);
          },
          fieldViewBuilder: (
            BuildContext context,
            TextEditingController textEditingController,
            FocusNode focusNode,
            VoidCallback onFieldSubmitted,
          ) {
            focusNode.addListener(() {
              if (!focusNode.hasFocus) {
                // Restore previous text if focus lost without selecting a new option
                if (textEditingController.text.trim().isEmpty &&
                    initialText.isNotEmpty) {
                  textEditingController.text = initialText;
                }
              }
            });

            return TextFormField(
              controller: textEditingController,
              focusNode: focusNode,
              style: AppTypography.body.copyWith(
                color: AppColors.textPrimary,
              ),
              onTap: () {
                // Clear field on tap to allow typing fresh query easily
                if (textEditingController.text == initialText) {
                  textEditingController.clear();
                }
              },
              validator: (val) {
                if (val == null || val.trim().isEmpty) {
                  return 'Please select a university';
                }
                return null;
              },
              decoration: InputDecoration(
                prefixIcon: const Icon(
                  Icons.account_balance_outlined,
                  color: AppColors.textSecondary,
                  size: 20,
                ),
                suffixIcon: textEditingController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(
                          Icons.clear,
                          color: AppColors.textSecondary,
                          size: 18,
                        ),
                        onPressed: () {
                          textEditingController.clear();
                        },
                      )
                    : const Icon(
                        Icons.arrow_drop_down,
                        color: AppColors.textSecondary,
                        size: 24,
                      ),
                hintText: 'Search & select university',
                hintStyle: AppTypography.supportingText.copyWith(
                  color: AppColors.textSecondary,
                ),
                filled: true,
                fillColor: AppColors.surface,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.defaultSpacing,
                  vertical: 16,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.input),
                  borderSide: BorderSide(
                    color: AppColors.border.withAlpha(150),
                    width: 1,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.input),
                  borderSide: BorderSide(
                    color: AppColors.border.withAlpha(150),
                    width: 1,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.input),
                  borderSide: const BorderSide(
                    color: AppColors.primary,
                    width: 1.5,
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.input),
                  borderSide: const BorderSide(
                    color: AppColors.error,
                    width: 1,
                  ),
                ),
              ),
            );
          },
          optionsViewBuilder: (
            BuildContext context,
            AutocompleteOnSelected<UniversityModel> onSelectedOption,
            Iterable<UniversityModel> options,
          ) {
            return Align(
              alignment: Alignment.topLeft,
              child: Material(
                elevation: 4.0,
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppRadius.card),
                child: Container(
                  width: MediaQuery.of(context).size.width -
                      (AppSpacing.screenHorizontal * 2),
                  constraints: const BoxConstraints(maxHeight: 220.0),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(AppRadius.card),
                    border: Border.all(
                      color: AppColors.border.withAlpha(150),
                      width: 1,
                    ),
                    boxShadow: AppElevation.level1,
                  ),
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    shrinkWrap: true,
                    itemCount: options.length,
                    separatorBuilder: (context, index) => const Divider(
                      height: 1,
                      color: AppColors.divider,
                    ),
                    itemBuilder: (BuildContext context, int index) {
                      final option = options.elementAt(index);
                      return ListTile(
                        dense: true,
                        title: Text(
                          option.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.body.copyWith(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        subtitle: Text(
                          'Courses: ${option.courses.join(", ")}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.supportingText.copyWith(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        onTap: () {
                          onSelectedOption(option);
                        },
                      );
                    },
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
