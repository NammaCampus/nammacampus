import 'package:flutter_riverpod/flutter_riverpod.dart';

export 'selected_category_provider.dart';
export 'subject_categories_provider.dart';

/// String-based StateProvider initialized strictly to 'Notes' by default.
final subjectCategoryFilterProvider = StateProvider<String>((ref) => 'Notes');
