import 'dart:convert';
import 'dart:io';

/// Standalone CLI Seed Script for NammaCampus Firestore Database
///
/// Features:
/// 1. Pure Dart implementation (Runs anywhere via `dart run bin/seed_firestore.dart`).
/// 2. Supports:
///    - Direct Execution: `dart run bin/seed_firestore.dart`
///    - ID Token / OAuth Token: `dart run bin/seed_firestore.dart --token <ID_TOKEN>`
///    - Email/Password Auth: `dart run bin/seed_firestore.dart --email <EMAIL> --password <PASSWORD>`
///    - Custom UID: `dart run bin/seed_firestore.dart --uid <TARGET_UID>`
/// 3. Seeds:
///    - /universities/vtu
///    - /resources/ (3 initial VTU 2022 scheme documents: Note, PYQ, Syllabus)
///    - /users/{uid} (Test student profile with university: 'vtu', courseId: 'btech_cse', syllabusScheme: '2022', semester: 4)

const String projectId = 'nammacampus-c678b';
const String apiKey = 'AIzaSyC4SWTrVXht8B79nDD8wv5hfzTkcFhl6p4';
final String firestoreBaseUrl =
    'https://firestore.googleapis.com/v1/projects/$projectId/databases/(default)/documents';
const String authSignInUrl =
    'https://identitytoolkit.googleapis.com/v1/accounts:signInWithPassword?key=$apiKey';

/// Encodes standard Dart types into Firestore REST Document Value format
Map<String, dynamic> toFirestoreValue(dynamic value) {
  if (value == null) {
    return {'nullValue': null};
  } else if (value is bool) {
    return {'booleanValue': value};
  } else if (value is int) {
    return {'integerValue': value.toString()};
  } else if (value is double) {
    return {'doubleValue': value};
  } else if (value is String) {
    return {'stringValue': value};
  } else if (value is DateTime) {
    return {'timestampValue': value.toUtc().toIso8601String()};
  } else if (value is List) {
    return {
      'arrayValue': {
        'values': value.map((e) => toFirestoreValue(e)).toList(),
      }
    };
  } else if (value is Map<String, dynamic>) {
    return {
      'mapValue': {
        'fields': value.map((k, v) => MapEntry(k, toFirestoreValue(v))),
      }
    };
  } else {
    return {'stringValue': value.toString()};
  }
}

/// Sign in using Firebase Auth REST API (Email / Password)
Future<Map<String, String>?> signInWithEmail(
  HttpClient client,
  String email,
  String password,
) async {
  try {
    final request = await client.postUrl(Uri.parse(authSignInUrl));
    request.headers.set('Content-Type', 'application/json');
    request.write(jsonEncode({
      'email': email,
      'password': password,
      'returnSecureToken': true,
    }));

    final response = await request.close();
    final responseBody = await response.transform(utf8.decoder).join();

    if (response.statusCode >= 200 && response.statusCode < 300) {
      final json = jsonDecode(responseBody) as Map<String, dynamic>;
      final idToken = json['idToken'] as String?;
      final localId = json['localId'] as String?;
      if (idToken != null && localId != null) {
        return {'idToken': idToken, 'localId': localId};
      }
    } else {
      stderr.writeln('⚠️ Firebase Auth sign-in failed: $responseBody');
    }
  } catch (e) {
    stderr.writeln('⚠️ Auth error: $e');
  }
  return null;
}

/// Helper to write/update a document in Firestore via REST API
Future<bool> setFirestoreDocument({
  required HttpClient client,
  required String collection,
  required String documentId,
  required Map<String, dynamic> data,
  String? idToken,
}) async {
  final url = Uri.parse('$firestoreBaseUrl/$collection/$documentId?key=$apiKey');
  final request = await client.patchUrl(url);
  request.headers.set('Content-Type', 'application/json');
  if (idToken != null && idToken.isNotEmpty) {
    request.headers.set('Authorization', 'Bearer $idToken');
  }

  final fields = data.map((key, value) => MapEntry(key, toFirestoreValue(value)));
  final payload = jsonEncode({'fields': fields});

  request.write(payload);
  final response = await request.close();
  final responseBody = await response.transform(utf8.decoder).join();

  if (response.statusCode >= 200 && response.statusCode < 300) {
    return true;
  } else {
    stderr.writeln('   ❌ Failed to write $collection/$documentId (Status ${response.statusCode})');
    stderr.writeln('   Response: $responseBody');
    return false;
  }
}

void main(List<String> args) async {
  stdout.writeln('==================================================');
  stdout.writeln('🚀 Starting NammaCampus Firestore Seeding Script');
  stdout.writeln('   Project ID: $projectId');
  stdout.writeln('==================================================');

  String? cliUid;
  String? passedToken;
  String? email;
  String? password;

  for (int i = 0; i < args.length; i++) {
    if ((args[i] == '--uid' || args[i] == '-u') && i + 1 < args.length) {
      cliUid = args[i + 1];
    } else if ((args[i] == '--token' || args[i] == '-t') && i + 1 < args.length) {
      passedToken = args[i + 1];
    } else if (args[i] == '--email' && i + 1 < args.length) {
      email = args[i + 1];
    } else if (args[i] == '--password' && i + 1 < args.length) {
      password = args[i + 1];
    }
  }

  final client = HttpClient();
  final now = DateTime.now().toUtc();
  String? idToken = passedToken;
  String targetUid = cliUid ?? 'test_user_vtu_cse_001';
  bool allSuccess = true;

  try {
    if (email != null && password != null) {
      stdout.writeln('🔑 Authenticating via Firebase Auth ($email)...');
      final authSession = await signInWithEmail(client, email, password);
      if (authSession != null) {
        idToken = authSession['idToken'];
        if (cliUid == null) {
          targetUid = authSession['localId']!;
        }
        stdout.writeln('✅ Authenticated successfully as UID: $targetUid');
      }
    } else if (idToken != null) {
      stdout.writeln('🔑 Using provided Bearer ID Token for Firestore operations.');
    } else {
      stdout.writeln('ℹ️ Running without explicit auth token. (Pass --token <id_token> or --email/--password if security rules require auth).');
    }

    stdout.writeln('👤 Target Test User UID: $targetUid\n');

    // ----------------------------------------------------
    // STEP 1: Seed University Document (/universities/vtu)
    // ----------------------------------------------------
    stdout.writeln('🏛️ [1/3] Seeding /universities/vtu ...');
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
      'updatedAt': now,
    };

    final vtuSuccess = await setFirestoreDocument(
      client: client,
      collection: 'universities',
      documentId: 'vtu',
      data: vtuData,
      idToken: idToken,
    );

    if (vtuSuccess) {
      stdout.writeln('   ✅ /universities/vtu seeded successfully.');
    } else {
      allSuccess = false;
    }

    // ----------------------------------------------------
    // STEP 2: Seed Resource Documents (/resources/)
    // ----------------------------------------------------
    stdout.writeln('\n📚 [2/3] Seeding /resources (3 VTU 2022 documents) ...');

    final resources = [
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
        'fileUrl': 'https://cdn.nammacampus.com/vtu/btech_cse/2022/sem_4/21cs42/note/module_1_daa_notes.pdf',
        'cdnUrl': 'https://cdn.nammacampus.com/vtu/btech_cse/2022/sem_4/21cs42/note/module_1_daa_notes.pdf',
        'storagePath': 'vtu/btech_cse/2022/sem_4/21cs42/note/module_1_daa_notes.pdf',
        'sizeInBytes': 4829104,
        'pageCount': 42,
        'mimeType': 'application/pdf',
        'verified': true,
        'downloadCount': 128,
        'uploadedAt': now,
        'createdAt': now,
        'updatedAt': now,
      },
      {
        'id': 'res_vtu_cse_22_s4_21cs42_pyq2023',
        'title': '2023 July Question Paper - Design and Analysis of Algorithms',
        'subjectName': 'Design and Analysis of Algorithms',
        'subjectCode': '21CS42',
        'universityId': 'vtu',
        'courseId': 'btech_cse',
        'course': 'btech_cse',
        'syllabusScheme': '2022',
        'semester': 4,
        'category': 'pyq',
        'unit': null,
        'academicYear': '2022-2023',
        'fileUrl': 'https://cdn.nammacampus.com/vtu/btech_cse/2022/sem_4/21cs42/pyq/2023_july_question_paper.pdf',
        'cdnUrl': 'https://cdn.nammacampus.com/vtu/btech_cse/2022/sem_4/21cs42/pyq/2023_july_question_paper.pdf',
        'storagePath': 'vtu/btech_cse/2022/sem_4/21cs42/pyq/2023_july_question_paper.pdf',
        'sizeInBytes': 1245000,
        'pageCount': 4,
        'mimeType': 'application/pdf',
        'verified': true,
        'downloadCount': 310,
        'uploadedAt': now,
        'createdAt': now,
        'updatedAt': now,
      },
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
        'fileUrl': 'https://cdn.nammacampus.com/vtu/btech_cse/2022/sem_4/21cs42/syllabus/syllabus_copy.pdf',
        'cdnUrl': 'https://cdn.nammacampus.com/vtu/btech_cse/2022/sem_4/21cs42/syllabus/syllabus_copy.pdf',
        'storagePath': 'vtu/btech_cse/2022/sem_4/21cs42/syllabus/syllabus_copy.pdf',
        'sizeInBytes': 654320,
        'pageCount': 3,
        'mimeType': 'application/pdf',
        'verified': true,
        'downloadCount': 540,
        'uploadedAt': now,
        'createdAt': now,
        'updatedAt': now,
      },
    ];

    for (final res in resources) {
      final docId = res['id'] as String;
      final success = await setFirestoreDocument(
        client: client,
        collection: 'resources',
        documentId: docId,
        data: res,
        idToken: idToken,
      );
      if (success) {
        stdout.writeln('   ✅ /resources/$docId seeded [${res['category']}].');
      } else {
        allSuccess = false;
      }
    }

    // ----------------------------------------------------
    // STEP 3: Seed / Update Test User Profile (/users/{uid})
    // ----------------------------------------------------
    stdout.writeln('\n👤 [3/3] Seeding test user profile /users/$targetUid ...');
    final userData = {
      'uid': targetUid,
      'email': 'student.vtu@nammacampus.edu',
      'displayName': 'Test VTU Student',
      'universityId': 'vtu',
      'courseId': 'btech_cse',
      'course': 'btech_cse',
      'syllabusScheme': '2022',
      'semester': 4,
      'isOnboardingComplete': true,
      'analyticsConsent': true,
      'consentGivenAt': now,
      'updatedAt': now,
      'createdAt': now,
    };

    final userSuccess = await setFirestoreDocument(
      client: client,
      collection: 'users',
      documentId: targetUid,
      data: userData,
      idToken: idToken,
    );

    if (userSuccess) {
      stdout.writeln('   ✅ /users/$targetUid updated successfully.');
    } else {
      allSuccess = false;
    }

    stdout.writeln('\n==================================================');
    if (allSuccess) {
      stdout.writeln('🎉 All Firestore documents seeded successfully!');
    } else {
      stdout.writeln('⚠️ Some documents failed to seed due to Security Rules (request.auth != null).');
      stdout.writeln('   👉 Pass --token <AUTH_ID_TOKEN> or --email/--password to authenticate.');
    }
    stdout.writeln('==================================================');
  } finally {
    client.close();
  }
}
