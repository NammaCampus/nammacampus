// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserModelImpl _$$UserModelImplFromJson(Map<String, dynamic> json) =>
    _$UserModelImpl(
      uid: json['uid'] as String,
      email: json['email'] as String,
      displayName: json['displayName'] as String?,
      photoUrl: json['photoUrl'] as String?,
      universityId: json['universityId'] as String?,
      course: json['course'] as String?,
      courseId: json['courseId'] as String?,
      syllabusScheme: json['syllabusScheme'] as String? ?? '2022',
      semester: (json['semester'] as num?)?.toInt(),
      isOnboardingComplete: json['isOnboardingComplete'] as bool? ?? false,
      createdAt: const TimestampConverter().fromJson(
        json['createdAt'] as Timestamp?,
      ),
      updatedAt: const TimestampConverter().fromJson(
        json['updatedAt'] as Timestamp?,
      ),
    );

Map<String, dynamic> _$$UserModelImplToJson(_$UserModelImpl instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'email': instance.email,
      'displayName': instance.displayName,
      'photoUrl': instance.photoUrl,
      'universityId': instance.universityId,
      'course': instance.course,
      'courseId': instance.courseId,
      'syllabusScheme': instance.syllabusScheme,
      'semester': instance.semester,
      'isOnboardingComplete': instance.isOnboardingComplete,
      'createdAt': const TimestampConverter().toJson(instance.createdAt),
      'updatedAt': const TimestampConverter().toJson(instance.updatedAt),
    };
