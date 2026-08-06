import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/models/resource_model.dart';

class DevSeedService {
  static Future<void> seedMockResources() async {
    final firestore = FirebaseFirestore.instance;
    final resourcesCollection = firestore.collection('resources');
    final documentsCollection = firestore.collection('documents');
    final now = DateTime.now();

    const pdfUrl =
        'https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf';

    final mockResources = [
      ResourceModel(
        id: '',
        title: 'DBMS – Unit 3 Data Models',
        description:
            'Comprehensive notes covering ER diagrams, Relational Algebra, and Normalization.',
        cdnUrl: pdfUrl,
        fileType: 'notes',
        universityId: 'kud_dharwad',
        course: 'BCA',
        semester: 5,
        subjectName: 'DBMS',
        uploadedBy: 'system_admin',
        hasAcceptedTerms: true,
        consentTimestamp: now,
        createdAt: now,
      ),
      ResourceModel(
        id: '',
        title: 'DBMS 2024 Question Paper',
        description: 'Previous year question paper with solution guidelines.',
        cdnUrl: pdfUrl,
        fileType: 'pyq',
        universityId: 'kud_dharwad',
        course: 'BCA',
        semester: 5,
        subjectName: 'DBMS',
        uploadedBy: 'system_admin',
        hasAcceptedTerms: true,
        consentTimestamp: now,
        createdAt: now.add(const Duration(seconds: 1)),
      ),
      ResourceModel(
        id: '',
        title: 'DBMS Lab Assignment 1',
        description: 'SQL queries assignment on DDL, DML, and Joins.',
        cdnUrl: pdfUrl,
        fileType: 'assignment',
        universityId: 'kud_dharwad',
        course: 'BCA',
        semester: 5,
        subjectName: 'DBMS',
        uploadedBy: 'system_admin',
        hasAcceptedTerms: true,
        consentTimestamp: now,
        createdAt: now.add(const Duration(seconds: 2)),
      ),
      ResourceModel(
        id: '',
        title: 'DBMS Syllabus & Exam Pattern',
        description: 'Official KUD BCA Semester 5 DBMS syllabus.',
        cdnUrl: pdfUrl,
        fileType: 'syllabus',
        universityId: 'kud_dharwad',
        course: 'BCA',
        semester: 5,
        subjectName: 'DBMS',
        uploadedBy: 'system_admin',
        hasAcceptedTerms: true,
        consentTimestamp: now,
        createdAt: now.add(const Duration(seconds: 3)),
      ),
      ResourceModel(
        id: '',
        title: 'Operating Systems Process Management',
        description: 'Process scheduling algorithms, deadlocks, and threads.',
        cdnUrl: pdfUrl,
        fileType: 'notes',
        universityId: 'kud_dharwad',
        course: 'BCA',
        semester: 5,
        subjectName: 'OS',
        uploadedBy: 'system_admin',
        hasAcceptedTerms: true,
        consentTimestamp: now,
        createdAt: now.add(const Duration(seconds: 4)),
      ),
      ResourceModel(
        id: '',
        title: 'Computer Networks OSI Model',
        description: 'Detailed explanation of 7 layers of OSI and TCP/IP stack.',
        cdnUrl: pdfUrl,
        fileType: 'notes',
        universityId: 'kud_dharwad',
        course: 'BCA',
        semester: 5,
        subjectName: 'CN',
        uploadedBy: 'system_admin',
        hasAcceptedTerms: true,
        consentTimestamp: now,
        createdAt: now.add(const Duration(seconds: 5)),
      ),
      ResourceModel(
        id: '',
        title: 'Java Programming OOP Concepts',
        description: 'Inheritance, Polymorphism, Abstraction, and Interfaces.',
        cdnUrl: pdfUrl,
        fileType: 'notes',
        universityId: 'kud_dharwad',
        course: 'BCA',
        semester: 5,
        subjectName: 'Java',
        uploadedBy: 'system_admin',
        hasAcceptedTerms: true,
        consentTimestamp: now,
        createdAt: now.add(const Duration(seconds: 6)),
      ),
      ResourceModel(
        id: '',
        title: 'Software Engineering Agile Methodology',
        description: 'Scrum, Kanban, and SDLC models.',
        cdnUrl: pdfUrl,
        fileType: 'notes',
        universityId: 'kud_dharwad',
        course: 'BCA',
        semester: 5,
        subjectName: 'SE',
        uploadedBy: 'system_admin',
        hasAcceptedTerms: true,
        consentTimestamp: now,
        createdAt: now.add(const Duration(seconds: 7)),
      ),
    ];

    final batch = firestore.batch();

    for (final resource in mockResources) {
      final docRef = resourcesCollection.doc();
      final updatedResource = resource.copyWith(id: docRef.id);
      batch.set(docRef, updatedResource.toJson());

      // Also seed 'documents' collection for DocumentModel queries
      final docItemRef = documentsCollection.doc(docRef.id);
      batch.set(docItemRef, {
        'docId': docRef.id,
        'universityId': resource.universityId,
        'courseId': resource.course,
        'semester': resource.semester,
        'subject': resource.subjectName,
        'title': resource.title,
        'pdfUrl': resource.cdnUrl,
        'createdAt': (resource.createdAt ?? now).toIso8601String(),
      });
    }

    await batch.commit();
  }
}
