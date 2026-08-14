import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/models/resource_category.dart';
import '../../../domain/models/resource_model.dart';
import 'resource_providers.dart';
import 'search_filter_provider.dart';

/// In-memory filtered resource provider matching search query and category filter
final filteredResourcesProvider = Provider<List<ResourceModel>>((ref) {
  final baseResourcesAsync = ref.watch(universityResourcesProvider);
  final baseList = baseResourcesAsync.valueOrNull ?? [];
  final searchQuery = ref.watch(searchQueryProvider).trim().toLowerCase();
  final selectedFilter = ref.watch(selectedFilterProvider).trim();

  return baseList.where((resource) {
    // 1. Search Query filter (matches title, subject name, or subject code)
    if (searchQuery.isNotEmpty) {
      final titleMatch = resource.title.toLowerCase().contains(searchQuery);
      final subjectNameMatch =
          resource.subjectName.toLowerCase().contains(searchQuery);
      final subjectCodeMatch =
          resource.subjectCode.toLowerCase().contains(searchQuery);

      if (!titleMatch && !subjectNameMatch && !subjectCodeMatch) {
        return false;
      }
    }

    // 2. Category filter (unless filter is 'All')
    if (selectedFilter.isNotEmpty &&
        selectedFilter.toLowerCase() != 'all') {
      final filterCategory =
          ResourceCategoryExtension.fromString(selectedFilter);
      if (filterCategory != ResourceCategory.all &&
          resource.category != filterCategory) {
        return false;
      }
    }

    return true;
  }).toList();
});
