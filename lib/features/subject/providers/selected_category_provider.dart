import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/models/resource_category.dart';

/// StateProvider family holding the active selected category for [subjectCode].
/// Initialized strictly to [ResourceCategory.note] ('Notes') by default.
final selectedSubjectCategoryProvider =
    StateProvider.family.autoDispose<ResourceCategory, String>((ref, subjectCode) {
  return ResourceCategory.note;
});
