import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../auth/data/auth_repository.dart';
import '../domain/document_model.dart';

class DocumentRepository {
  final FirebaseFirestore _firestore;

  DocumentRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  Future<List<DocumentModel>> getFilteredDocuments({
    required String universityId,
    required String courseId,
    required int semester,
  }) async {
    QuerySnapshot<Map<String, dynamic>> querySnapshot;
    try {
      querySnapshot = await _firestore
          .collection('documents')
          .where('universityId', isEqualTo: universityId)
          .where('courseId', isEqualTo: courseId)
          .where('semester', isEqualTo: semester)
          .get();
    } catch (_) {
      try {
        querySnapshot = await _firestore.collection('documents').get();
      } catch (_) {
        return [];
      }
    }

    final resultList = <DocumentModel>[];

    for (final doc in querySnapshot.docs) {
      try {
        final rawData = doc.data();
        final data = Map<String, dynamic>.from(rawData);

        final docId = doc.id;
        final docUniId = (data['universityId'] ??
                data['university_id'] ??
                data['university'] ??
                '')
            ?.toString() ??
            '';
        final docCourseId = (data['courseId'] ??
                data['course_id'] ??
                data['course'] ??
                '')
            ?.toString() ??
            '';

        int docSem = 0;
        final rawSem = data['semester'] ?? data['sem'];
        if (rawSem is int) {
          docSem = rawSem;
        } else if (rawSem is num) {
          docSem = rawSem.toInt();
        } else if (rawSem is String) {
          docSem = int.tryParse(rawSem) ?? 0;
        }

        // If fallback query was used, filter in memory
        if (universityId.isNotEmpty &&
            docUniId.isNotEmpty &&
            docUniId != universityId) {
          continue;
        }
        if (courseId.isNotEmpty &&
            docCourseId.isNotEmpty &&
            docCourseId != courseId) {
          continue;
        }
        if (semester != 0 && docSem != 0 && docSem != semester) {
          continue;
        }

        final subject = (data['subject'] ??
                data['subjectName'] ??
                data['subject_name'] ??
                '')
            ?.toString() ??
            '';
        final title = (data['title'] ??
                data['name'] ??
                data['documentTitle'] ??
                '')
            ?.toString() ??
            '';
        final pdfUrl = (data['pdfUrl'] ??
                data['pdf_url'] ??
                data['url'] ??
                data['fileUrl'] ??
                data['link'] ??
                '')
            ?.toString() ??
            '';

        final sanitizedMap = <String, dynamic>{
          'docId': docId,
          'universityId': docUniId,
          'courseId': docCourseId,
          'semester': docSem,
          'subject': subject,
          'title': title,
          'pdfUrl': pdfUrl,
        };

        resultList.add(DocumentModel.fromJson(sanitizedMap));
      } catch (_) {
        // Prevent single corrupted document from breaking the whole screen
      }
    }

    return resultList;
  }
}

final documentRepositoryProvider = Provider<DocumentRepository>((ref) {
  return DocumentRepository();
});

final universityDocumentsProvider =
    FutureProvider<List<DocumentModel>>((ref) async {
  final profileAsync = ref.watch(currentUserProfileProvider);
  final userProfile = profileAsync.valueOrNull;

  final uniId = userProfile?.universityId ?? '';
  final cId = userProfile?.courseId ?? '';
  final sem = userProfile?.semester ?? 0;

  if (userProfile == null ||
      uniId.trim().isEmpty ||
      cId.trim().isEmpty ||
      sem == 0) {
    return [];
  }

  final repository = ref.watch(documentRepositoryProvider);
  return repository.getFilteredDocuments(
    universityId: uniId,
    courseId: cId,
    semester: sem,
  );
});
