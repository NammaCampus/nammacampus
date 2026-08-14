import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/models/resource_category.dart';
import '../../home/providers/resource_providers.dart';

/// Logical ordering of categories in the filter bar with 'Notes' strictly as the first element.
const _categoryOrder = [
  ResourceCategory.note,
  ResourceCategory.pyq,
  ResourceCategory.syllabus,
  ResourceCategory.assignment,
  ResourceCategory.record,
];

/// Provider that dynamically extracts unique categories from the fetched resources for [subjectCode],
/// orders them logically with 'Notes' strictly first, and appends [ResourceCategory.all] as the last element.
final dynamicSubjectCategoriesProvider =
    Provider.family.autoDispose<List<ResourceCategory>, String>((ref, subjectCode) {
  final resourcesAsync = ref.watch(subjectResourcesProvider(subjectCode));
  final resources = resourcesAsync.valueOrNull ?? [];

  if (resources.isEmpty) {
    return const [ResourceCategory.note, ResourceCategory.all];
  }

  // Extract unique categories present in the resources
  final presentCategories = resources.map((r) => r.category).toSet();

  // Order according to the defined logical hierarchy (Notes strictly first)
  final ordered = _categoryOrder
      .where((cat) => presentCategories.contains(cat))
      .toList();

  // Add any extra category that might exist but wasn't in _categoryOrder
  for (final cat in presentCategories) {
    if (!ordered.contains(cat) && cat != ResourceCategory.all) {
      ordered.add(cat);
    }
  }

  // Strictly append 'All' as the last element
  ordered.add(ResourceCategory.all);

  return ordered;
});
