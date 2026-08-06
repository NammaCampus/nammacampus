import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/models/resource_model.dart';

class DevSeedService {
  static Future<void> seedMockResources() async {
    final collection = FirebaseFirestore.instance.collection('resources');
    final now = DateTime.now();

    final mockResources = [
      ResourceModel(
        id: '',
        title: 'Software Engineering Notes',
        description: 'Comprehensive notes covering SDLC, Agile, and UML diagrams.',
        cdnUrl: 'https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf',
        fileType: 'notes',
        universityId: 'kud_dharwad',
        course: 'BCA',
        semester: 5,
        subjectName: 'Software Engineering',
        uploadedBy: 'system_admin',
        hasAcceptedTerms: true,
        consentTimestamp: now,
        createdAt: now,
      ),
      ResourceModel(
        id: '',
        title: 'Web Technology & PHP Notes',
        description: 'Detailed guide to PHP, HTML5, CSS3, and JavaScript basics.',
        cdnUrl: 'https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf',
        fileType: 'notes',
        universityId: 'kud_dharwad',
        course: 'BCA',
        semester: 5,
        subjectName: 'Web Technology',
        uploadedBy: 'system_admin',
        hasAcceptedTerms: true,
        consentTimestamp: now,
        createdAt: now.add(const Duration(seconds: 1)),
      ),
      ResourceModel(
        id: '',
        title: 'Database Management Systems Syllabus',
        description: 'Official KUD BCA Semester 5 DBMS syllabus and exam pattern.',
        cdnUrl: 'https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf',
        fileType: 'syllabus',
        universityId: 'kud_dharwad',
        course: 'BCA',
        semester: 5,
        subjectName: 'DBMS',
        uploadedBy: 'system_admin',
        hasAcceptedTerms: true,
        consentTimestamp: now,
        createdAt: now.add(const Duration(seconds: 2)),
      ),
    ];

    final batch = FirebaseFirestore.instance.batch();

    for (final resource in mockResources) {
      final docRef = collection.doc();
      final updatedResource = resource.copyWith(id: docRef.id);
      batch.set(docRef, updatedResource.toJson());
    }

    await batch.commit();
  }
}
