import 'package:freezed_annotation/freezed_annotation.dart';

/// Enum representing the strict resource categories for NammaCampus Read-Only V1 architecture.
enum ResourceCategory {
  @JsonValue('syllabus')
  syllabus,
  @JsonValue('note')
  note,
  @JsonValue('pyq')
  pyq,
  @JsonValue('assignment')
  assignment,
  @JsonValue('record')
  record,
  @JsonValue('all')
  all,
}

/// Extension mapping ResourceCategory values to UI-friendly display names and string parsing logic.
extension ResourceCategoryExtension on ResourceCategory {
  String get displayName {
    switch (this) {
      case ResourceCategory.syllabus:
        return 'Syllabus';
      case ResourceCategory.note:
        return 'Notes';
      case ResourceCategory.pyq:
        return 'Previous Year Papers';
      case ResourceCategory.assignment:
        return 'Assignments';
      case ResourceCategory.record:
        return 'Lab Records';
      case ResourceCategory.all:
        return 'All';
    }
  }

  static ResourceCategory fromString(String category) {
    final clean = category.toLowerCase().trim();

    // First check exact match against displayName
    for (final val in ResourceCategory.values) {
      if (val.displayName.toLowerCase() == clean || val.name.toLowerCase() == clean) {
        return val;
      }
    }

    switch (clean) {
      case 'syllabus':
        return ResourceCategory.syllabus;
      case 'note':
      case 'notes':
      case 'pdf':
        return ResourceCategory.note;
      case 'pyq':
      case 'pyqs':
      case 'paper':
      case 'question_paper':
      case 'question paper':
      case 'question papers':
      case 'previous year paper':
      case 'previous year papers':
      case 'previous years papers':
        return ResourceCategory.pyq;
      case 'assignment':
      case 'assignments':
        return ResourceCategory.assignment;
      case 'record':
      case 'records':
      case 'lab_record':
      case 'lab record':
      case 'lab records':
        return ResourceCategory.record;
      case 'all':
        return ResourceCategory.all;
      default:
        return ResourceCategory.note;
    }
  }
}
