import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'dynamic_academic_providers.dart';

/// Summary object representing a distinct subject extracted dynamically from Firestore resources
class SubjectSummary {
  final String subjectCode;
  final String subjectName;
  final int resourceCount;

  const SubjectSummary({
    required this.subjectCode,
    required this.subjectName,
    required this.resourceCount,
  });

  @override
  String toString() =>
      'SubjectSummary(code: $subjectCode, name: $subjectName, count: $resourceCount)';
}

/// StreamProvider dynamically extracting distinct subjects from Firestore /resources based on the user's active academic context
final dynamicSubjectsProvider = StreamProvider<List<SubjectSummary>>((ref) {
  final contextAsync = ref.watch(userAcademicContextProvider);
  final academicContext = contextAsync.valueOrNull;

  if (academicContext == null || !academicContext.isValid) {
    return Stream.value([]);
  }

  // Base query filtering by university and semester
  Query query = FirebaseFirestore.instance
      .collection('resources')
      .where('universityId', isEqualTo: academicContext.universityId)
      .where('semester', isEqualTo: academicContext.semester);

  return query.snapshots().map((snapshot) {
    final Map<String, ({String name, String code, int count})> grouped = {};

    for (final doc in snapshot.docs) {
      final data = doc.data() as Map<String, dynamic>? ?? {};

      // Filter by courseId / course if specified in the resource document
      final docCourse = (data['courseId'] ?? data['course_id'] ?? data['course'] ?? '')?.toString().trim() ?? '';
      if (docCourse.isNotEmpty &&
          docCourse.toLowerCase() != academicContext.courseId.toLowerCase()) {
        continue;
      }

      // Filter by syllabusScheme if specified in both context and document
      final docScheme = (data['syllabusScheme'] ?? data['scheme'] ?? data['syllabus_scheme'] ?? '')?.toString().trim() ?? '';
      if (academicContext.syllabusScheme.isNotEmpty &&
          docScheme.isNotEmpty &&
          docScheme.toLowerCase() != academicContext.syllabusScheme.toLowerCase()) {
        continue;
      }

      final rawCode = (data['subjectCode'] ?? data['code'] ?? '')?.toString().trim() ?? '';
      final rawName = (data['subjectName'] ?? data['subject'] ?? data['title'] ?? '')?.toString().trim() ?? '';

      final subjectCode = rawCode.isNotEmpty ? rawCode : rawName;
      final subjectName = rawName.isNotEmpty ? rawName : rawCode;

      if (subjectCode.isEmpty && subjectName.isEmpty) continue;

      final key = subjectCode.toLowerCase();

      final existing = grouped[key];
      if (existing != null) {
        grouped[key] = (
          name: existing.name.isNotEmpty ? existing.name : subjectName,
          code: existing.code.isNotEmpty ? existing.code : subjectCode,
          count: existing.count + 1,
        );
      } else {
        grouped[key] = (
          name: subjectName,
          code: subjectCode,
          count: 1,
        );
      }
    }

    final list = grouped.values
        .map((e) => SubjectSummary(
              subjectCode: e.code,
              subjectName: e.name,
              resourceCount: e.count,
            ))
        .toList();

    // Sort alphabetically by subjectName
    list.sort((a, b) => a.subjectName.compareTo(b.subjectName));
    return list;
  });
});
