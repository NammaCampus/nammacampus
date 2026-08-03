import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/user_model.dart';

part 'auth_repository.g.dart';

class AuthRepository {
  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;
  final GoogleSignIn _googleSignIn;

  AuthRepository({
    FirebaseAuth? firebaseAuth,
    FirebaseFirestore? firestore,
    GoogleSignIn? googleSignIn,
  })  : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance,
        _googleSignIn = googleSignIn ?? GoogleSignIn();

  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

  User? get currentUser => _firebaseAuth.currentUser;

  Future<UserCredential?> signInWithGoogle() async {
    final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
    if (googleUser == null) return null;

    final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;

    final OAuthCredential credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    final userCredential =
        await _firebaseAuth.signInWithCredential(credential);
    final user = userCredential.user;
    if (user != null) {
      final userDoc = await _firestore.collection('users').doc(user.uid).get();
      if (!userDoc.exists) {
        await _firestore.collection('users').doc(user.uid).set({
          'uid': user.uid,
          'email': user.email ?? '',
          'universityId': '',
          'courseId': '',
          'semester': 0,
          'consentGivenAt': FieldValue.serverTimestamp(),
          'analyticsConsent': true,
        });
      }
    }
    return userCredential;
  }

  Future<UserModel?> getUserProfile(String uid) async {
    try {
      final docSnapshot = await _firestore.collection('users').doc(uid).get();
      if (!docSnapshot.exists || docSnapshot.data() == null) {
        return null;
      }
      final rawData = docSnapshot.data()!;
      final data = Map<String, dynamic>.from(rawData);

      final userUid = (data['uid'] ?? uid)?.toString() ?? uid;
      final email = (data['email'] ?? '')?.toString() ?? '';
      final universityId = (data['universityId'] ?? data['university_id'] ?? '')?.toString() ?? '';
      final courseId = (data['courseId'] ?? data['course_id'] ?? '')?.toString() ?? '';

      int semester = 0;
      final rawSem = data['semester'] ?? data['sem'];
      if (rawSem is int) {
        semester = rawSem;
      } else if (rawSem is num) {
        semester = rawSem.toInt();
      } else if (rawSem is String) {
        semester = int.tryParse(rawSem) ?? 0;
      }

      DateTime? consentGivenAt;
      if (data['consentGivenAt'] is Timestamp) {
        consentGivenAt = (data['consentGivenAt'] as Timestamp).toDate();
      } else if (data['consentGivenAt'] is String) {
        consentGivenAt = DateTime.tryParse(data['consentGivenAt']);
      }

      final analyticsConsent = data['analyticsConsent'] == true;

      return UserModel(
        uid: userUid,
        email: email,
        universityId: universityId,
        courseId: courseId,
        semester: semester,
        consentGivenAt: consentGivenAt,
        analyticsConsent: analyticsConsent,
      );
    } catch (_) {
      return UserModel(uid: uid);
    }
  }

  Future<bool> checkUserExists(String uid) async {
    final docSnapshot = await _firestore.collection('users').doc(uid).get();
    return docSnapshot.exists;
  }

  Future<void> createUserProfile({
    required String uid,
    required String email,
    bool analyticsConsent = true,
  }) async {
    await _firestore.collection('users').doc(uid).set({
      'uid': uid,
      'email': email,
      'universityId': '',
      'courseId': '',
      'semester': 0,
      'consentGivenAt': FieldValue.serverTimestamp(),
      'analyticsConsent': analyticsConsent,
    });
  }

  Future<void> updateUserAcademicProfile(
    String universityId,
    String courseId,
    int semester,
  ) async {
    final uid = _firebaseAuth.currentUser?.uid;
    if (uid == null) {
      throw Exception('User is not logged in');
    }

    await _firestore.collection('users').doc(uid).update({
      'universityId': universityId,
      'courseId': courseId,
      'semester': semester,
    });
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _firebaseAuth.signOut();
  }
}

@riverpod
AuthRepository authRepository(Ref ref) {
  return AuthRepository();
}

@riverpod
Stream<User?> authStateChanges(Ref ref) {
  final repository = ref.watch(authRepositoryProvider);
  return repository.authStateChanges;
}

@riverpod
Future<UserModel?> currentUserProfile(Ref ref) async {
  final authState = ref.watch(authStateChangesProvider);
  final user = authState.valueOrNull;
  if (user == null) return null;

  final repository = ref.watch(authRepositoryProvider);
  return repository.getUserProfile(user.uid);
}
