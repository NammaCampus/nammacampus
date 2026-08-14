import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

/// Database seeding and schema migration service for development & administrative operations.
class SeederService {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  SeederService({
    FirebaseFirestore? firestore,
    FirebaseAuth? auth,
  })  : _firestore = firestore ?? FirebaseFirestore.instance,
        _auth = auth ?? FirebaseAuth.instance;

  /// Executes a non-destructive schema migration on the `/users` collection for DPDP compliance testing.
  /// Strictly appends DPDP fields (`phone`, `phoneVerified`, `dpdpConsentTimestamp`)
  /// using merge updates without deleting existing profile data (email, name, uid, etc.).
  Future<void> migrateUserSchemaForDpdp() async {
    debugPrint('🚀 [SeederService] Starting DPDP user schema migration...');

    final usersSnapshot = await _firestore.collection('users').get();
    final batch = _firestore.batch();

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
      debugPrint('✅ [SeederService] Successfully migrated ${usersSnapshot.docs.length} user document(s).');
    } else {
      // If collection query returned no docs but there's a currentUser signed in
      final currentUser = _auth.currentUser;
      if (currentUser != null) {
        await _firestore.collection('users').doc(currentUser.uid).set(
          dpdpFields,
          SetOptions(merge: true),
        );
        debugPrint('✅ [SeederService] Migrated active user document for UID: ${currentUser.uid}.');
      }
    }

    debugPrint('User schema migration complete');
  }
}
