import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/utils/course_utils.dart';

class UserModel {
  final String uid;
  final String email;
  final String? displayName;
  final String? photoUrl;
  final String? universityId;
  final String? course;
  final String? courseId;
  final String? syllabusScheme;
  final int? semester;
  final bool isOnboardingComplete;
  final String? phone;
  final String? phoneNumber;
  final bool phoneVerified;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? consentGivenAt;
  final DateTime? dpdpConsentTimestamp;
  final bool analyticsConsent;

  const UserModel({
    required this.uid,
    required this.email,
    this.displayName,
    this.photoUrl,
    this.universityId,
    this.course,
    this.courseId,
    this.syllabusScheme = '2022',
    this.semester,
    this.isOnboardingComplete = false,
    this.phone,
    this.phoneNumber,
    this.phoneVerified = false,
    this.createdAt,
    this.updatedAt,
    this.consentGivenAt,
    this.dpdpConsentTimestamp,
    this.analyticsConsent = true,
  });

  UserModel copyWith({
    String? uid,
    String? email,
    String? displayName,
    String? photoUrl,
    String? universityId,
    String? course,
    String? courseId,
    String? syllabusScheme,
    int? semester,
    bool? isOnboardingComplete,
    String? phone,
    String? phoneNumber,
    bool? phoneVerified,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? consentGivenAt,
    DateTime? dpdpConsentTimestamp,
    bool? analyticsConsent,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      photoUrl: photoUrl ?? this.photoUrl,
      universityId: universityId ?? this.universityId,
      course: course ?? this.course,
      courseId: courseId ?? this.courseId,
      syllabusScheme: syllabusScheme ?? this.syllabusScheme,
      semester: semester ?? this.semester,
      isOnboardingComplete: isOnboardingComplete ?? this.isOnboardingComplete,
      phone: phone ?? this.phone,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      phoneVerified: phoneVerified ?? this.phoneVerified,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      consentGivenAt: consentGivenAt ?? this.consentGivenAt,
      dpdpConsentTimestamp: dpdpConsentTimestamp ?? this.dpdpConsentTimestamp,
      analyticsConsent: analyticsConsent ?? this.analyticsConsent,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'email': email,
      'displayName': displayName,
      'photoUrl': photoUrl,
      'universityId': universityId,
      'course': course,
      'courseId': courseId,
      'syllabusScheme': syllabusScheme,
      'semester': semester,
      'isOnboardingComplete': isOnboardingComplete,
      'phone': phone,
      'phoneNumber': phoneNumber,
      'phoneVerified': phoneVerified,
      'createdAt': createdAt != null ? Timestamp.fromDate(createdAt!) : null,
      'updatedAt': updatedAt != null ? Timestamp.fromDate(updatedAt!) : null,
      'consentGivenAt':
          consentGivenAt != null ? Timestamp.fromDate(consentGivenAt!) : null,
      'dpdpConsentTimestamp': dpdpConsentTimestamp != null
          ? Timestamp.fromDate(dpdpConsentTimestamp!)
          : null,
      'analyticsConsent': analyticsConsent,
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    DateTime? parseDate(dynamic value) {
      if (value is Timestamp) return value.toDate();
      if (value is String) return DateTime.tryParse(value);
      return null;
    }

    final rawPhone =
        json['phone']?.toString() ?? json['phoneNumber']?.toString();
    final rawCourse = json['course']?.toString();
    final rawCourseId =
        json['courseId']?.toString() ?? json['course_id']?.toString();

    String? course = rawCourse;
    String? courseId = rawCourseId;
    if (rawCourse != null && rawCourse.isNotEmpty) {
      courseId = CourseUtils.normalizeCourseId(rawCourse);
    } else if (rawCourseId != null && rawCourseId.isNotEmpty) {
      course = CourseUtils.getDisplayName(rawCourseId);
    }

    int? semester;
    if (json['semester'] is int) {
      semester = json['semester'] as int;
    } else if (json['semester'] is String) {
      semester = int.tryParse(json['semester'] as String);
    }

    return UserModel(
      uid: json['uid']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      displayName: json['displayName']?.toString(),
      photoUrl: json['photoUrl']?.toString(),
      universityId: json['universityId']?.toString(),
      course: course,
      courseId: courseId,
      syllabusScheme: json['syllabusScheme']?.toString() ?? '2022',
      semester: semester,
      isOnboardingComplete: json['isOnboardingComplete'] == true,
      phone: rawPhone,
      phoneNumber: rawPhone,
      phoneVerified: json['phoneVerified'] == true,
      createdAt: parseDate(json['createdAt']),
      updatedAt: parseDate(json['updatedAt']),
      consentGivenAt: parseDate(json['consentGivenAt']),
      dpdpConsentTimestamp: parseDate(json['dpdpConsentTimestamp']),
      analyticsConsent: json['analyticsConsent'] != false,
    );
  }

  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    final map = Map<String, dynamic>.from(data);
    map['uid'] = doc.id;
    return UserModel.fromJson(map);
  }
}
