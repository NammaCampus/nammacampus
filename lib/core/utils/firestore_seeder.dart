import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

/// Development utility to seed Firebase Firestore with test academic data.
/// Uses the active authenticated session from [FirebaseAuth].
Future<void> seedFirestoreData() async {
  final firestore = FirebaseFirestore.instance;
  final currentUser = FirebaseAuth.instance.currentUser;

  if (currentUser == null) {
    throw Exception('You must be signed in to seed Firestore.');
  }

  final uid = currentUser.uid;
  final email = currentUser.email ?? 'student@nammacampus.com';
  final displayName = currentUser.displayName ?? 'NammaCampus Student';
  final photoUrl = currentUser.photoURL;

  debugPrint('🚀 [FirestoreSeeder] Seeding database for UID: $uid ($email)...');

  // 1. Seed /universities/vtu
  final vtuData = {
    'universityId': 'vtu',
    'name': 'Visvesvaraya Technological University',
    'shortName': 'VTU',
    'logoUrl': 'https://cdn.nammacampus.com/assets/universities/vtu_logo.png',
    'isActive': true,
    'schemes': [
      {
        'schemeYear': '2022',
        'name': '2022 Scheme (NEP)',
        'isDefault': true,
      },
      {
        'schemeYear': '2021',
        'name': '2021 Scheme (Non-NEP)',
        'isDefault': false,
      },
      {
        'schemeYear': '2018',
        'name': '2018 Scheme (CBCS)',
        'isDefault': false,
      },
    ],
    'courses': [
      'Computer Science & Engineering',
      'Electronics & Communication Engineering',
      'Mechanical Engineering',
      'Civil Engineering',
      'Information Science & Engineering',
    ],
    'structuredCourses': [
      {
        'courseId': 'btech_cse',
        'courseName': 'Computer Science & Engineering',
        'degree': 'B.Tech',
        'totalSemesters': 8,
        'supportedSchemes': ['2022', '2021', '2018'],
      },
      {
        'courseId': 'btech_ece',
        'courseName': 'Electronics & Communication Engineering',
        'degree': 'B.Tech',
        'totalSemesters': 8,
        'supportedSchemes': ['2022', '2018'],
      },
    ],
    'updatedAt': FieldValue.serverTimestamp(),
  };

  await firestore
      .collection('universities')
      .doc('vtu')
      .set(vtuData, SetOptions(merge: true));
  debugPrint('✅ [FirestoreSeeder] /universities/vtu created/updated.');

  // 2. Seed /resources (Syllabus copy, Unit 1 note DAA, and Second subject note OS)
  final resources = [
    // Resource 1: Syllabus Copy
    {
      'id': 'res_vtu_cse_22_s4_21cs42_syllabus',
      'title': 'Official Syllabus Copy - Design and Analysis of Algorithms (2022 Scheme)',
      'subjectName': 'Design and Analysis of Algorithms',
      'subjectCode': '21CS42',
      'universityId': 'vtu',
      'courseId': 'btech_cse',
      'course': 'btech_cse',
      'syllabusScheme': '2022',
      'semester': 4,
      'category': 'syllabus',
      'unit': null,
      'academicYear': '2022-2026',
      'fileUrl':
          'https://cdn.nammacampus.com/vtu/btech_cse/2022/sem_4/21cs42/syllabus/syllabus_copy.pdf',
      'cdnUrl':
          'https://cdn.nammacampus.com/vtu/btech_cse/2022/sem_4/21cs42/syllabus/syllabus_copy.pdf',
      'storagePath':
          'vtu/btech_cse/2022/sem_4/21cs42/syllabus/syllabus_copy.pdf',
      'sizeInBytes': 654320,
      'pageCount': 3,
      'mimeType': 'application/pdf',
      'verified': true,
      'downloadCount': 540,
      'uploadedAt': FieldValue.serverTimestamp(),
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    },
    // Resource 2: Unit 1 Note (DAA)
    {
      'id': 'res_vtu_cse_22_s4_21cs42_m1',
      'title': 'Module 1 - Design and Analysis of Algorithms Complete Notes',
      'subjectName': 'Design and Analysis of Algorithms',
      'subjectCode': '21CS42',
      'universityId': 'vtu',
      'courseId': 'btech_cse',
      'course': 'btech_cse',
      'syllabusScheme': '2022',
      'semester': 4,
      'category': 'note',
      'unit': 1,
      'academicYear': '2023-2024',
      'fileUrl':
          'https://cdn.nammacampus.com/vtu/btech_cse/2022/sem_4/21cs42/note/module_1_daa_notes.pdf',
      'cdnUrl':
          'https://cdn.nammacampus.com/vtu/btech_cse/2022/sem_4/21cs42/note/module_1_daa_notes.pdf',
      'storagePath':
          'vtu/btech_cse/2022/sem_4/21cs42/note/module_1_daa_notes.pdf',
      'sizeInBytes': 4829104,
      'pageCount': 42,
      'mimeType': 'application/pdf',
      'verified': true,
      'downloadCount': 128,
      'uploadedAt': FieldValue.serverTimestamp(),
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    },
    // Resource 3: Second Subject Note (Operating Systems - 21CS43)
    {
      'id': 'res_vtu_cse_22_s4_21cs43_m1',
      'title': 'Module 1 - Operating Systems Architecture & Processes Notes',
      'subjectName': 'Operating Systems',
      'subjectCode': '21CS43',
      'universityId': 'vtu',
      'courseId': 'btech_cse',
      'course': 'btech_cse',
      'syllabusScheme': '2022',
      'semester': 4,
      'category': 'note',
      'unit': 1,
      'academicYear': '2023-2024',
      'fileUrl':
          'https://cdn.nammacampus.com/vtu/btech_cse/2022/sem_4/21cs43/note/module_1_os_notes.pdf',
      'cdnUrl':
          'https://cdn.nammacampus.com/vtu/btech_cse/2022/sem_4/21cs43/note/module_1_os_notes.pdf',
      'storagePath':
          'vtu/btech_cse/2022/sem_4/21cs43/note/module_1_os_notes.pdf',
      'sizeInBytes': 3910240,
      'pageCount': 36,
      'mimeType': 'application/pdf',
      'verified': true,
      'downloadCount': 215,
      'uploadedAt': FieldValue.serverTimestamp(),
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    },
  ];

  for (final resource in resources) {
    final docId = resource['id'] as String;
    await firestore
        .collection('resources')
        .doc(docId)
        .set(resource, SetOptions(merge: true));
    debugPrint('✅ [FirestoreSeeder] /resources/$docId created/updated.');
  }

  // 3. Update current user document /users/{uid}
  final userData = {
    'uid': uid,
    'email': email,
    'displayName': displayName,
    'photoUrl': photoUrl,
    'universityId': 'vtu',
    'courseId': 'btech_cse',
    'course': 'btech_cse',
    'syllabusScheme': '2022',
    'semester': 4,
    'isOnboardingComplete': true,
    'analyticsConsent': true,
    'consentGivenAt': FieldValue.serverTimestamp(),
    'updatedAt': FieldValue.serverTimestamp(),
  };

  await firestore
      .collection('users')
      .doc(uid)
      .set(userData, SetOptions(merge: true));
  debugPrint('✅ [FirestoreSeeder] /users/$uid updated successfully.');
}

/// Executes a non-destructive schema migration on the `/users` collection for DPDP compliance testing.
/// Strictly appends DPDP fields (`phone`, `phoneVerified`, `dpdpConsentTimestamp`)
/// using merge updates without deleting existing profile data (email, name, uid, etc.).
Future<void> migrateUserSchemaForDpdp() async {
  final firestore = FirebaseFirestore.instance;
  final auth = FirebaseAuth.instance;

  debugPrint('🚀 [FirestoreSeeder] Starting DPDP user schema migration...');

  final usersSnapshot = await firestore.collection('users').get();
  final batch = firestore.batch();

  final dpdpFields = <String, dynamic>{
    'phone': '', // Empty string to trigger the DPDP modal on login
    'phoneNumber': '',
    'phoneVerified': false,
    'dpdpConsentTimestamp': null,
  };

  if (usersSnapshot.docs.isNotEmpty) {
    for (final doc in usersSnapshot.docs) {
      batch.set(
        doc.reference,
        dpdpFields,
        SetOptions(merge: true),
      );
    }
    await batch.commit();
    debugPrint('✅ [FirestoreSeeder] Successfully migrated ${usersSnapshot.docs.length} user document(s).');
  } else {
    // If collection query returned no docs, update the active user's document
    final currentUser = auth.currentUser;
    if (currentUser != null) {
      await firestore.collection('users').doc(currentUser.uid).set(
        dpdpFields,
        SetOptions(merge: true),
      );
      debugPrint('✅ [FirestoreSeeder] Migrated active user document for UID: ${currentUser.uid}.');
    }
  }

  debugPrint('User schema migration complete');
}

