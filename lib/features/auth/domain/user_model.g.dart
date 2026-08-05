// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserModelImpl _$$UserModelImplFromJson(Map<String, dynamic> json) =>
    _$UserModelImpl(
      uid: json['uid'] as String? ?? '',
      email: json['email'] as String? ?? '',
      universityId: json['universityId'] as String? ?? '',
      courseId: json['courseId'] as String? ?? '',
      semester: (json['semester'] as num?)?.toInt() ?? 0,
      consentGivenAt: json['consentGivenAt'] == null
          ? null
          : DateTime.parse(json['consentGivenAt'] as String),
      analyticsConsent: json['analyticsConsent'] as bool? ?? true,
      phoneNumber: json['phoneNumber'] as String?,
    );

Map<String, dynamic> _$$UserModelImplToJson(_$UserModelImpl instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'email': instance.email,
      'universityId': instance.universityId,
      'courseId': instance.courseId,
      'semester': instance.semester,
      'consentGivenAt': instance.consentGivenAt?.toIso8601String(),
      'analyticsConsent': instance.analyticsConsent,
      'phoneNumber': instance.phoneNumber,
    };
