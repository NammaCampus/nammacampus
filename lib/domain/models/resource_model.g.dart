// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resource_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ResourceModelImpl _$$ResourceModelImplFromJson(Map<String, dynamic> json) =>
    _$ResourceModelImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      cdnUrl: json['cdnUrl'] as String,
      fileType: json['fileType'] as String,
      universityId: json['universityId'] as String,
      course: json['course'] as String,
      semester: (json['semester'] as num).toInt(),
      subjectName: json['subjectName'] as String,
      uploadedBy: json['uploadedBy'] as String,
      hasAcceptedTerms: json['hasAcceptedTerms'] as bool,
      consentTimestamp: const TimestampConverter().fromJson(
        json['consentTimestamp'] as Timestamp?,
      ),
      createdAt: const TimestampConverter().fromJson(
        json['createdAt'] as Timestamp?,
      ),
    );

Map<String, dynamic> _$$ResourceModelImplToJson(_$ResourceModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'cdnUrl': instance.cdnUrl,
      'fileType': instance.fileType,
      'universityId': instance.universityId,
      'course': instance.course,
      'semester': instance.semester,
      'subjectName': instance.subjectName,
      'uploadedBy': instance.uploadedBy,
      'hasAcceptedTerms': instance.hasAcceptedTerms,
      'consentTimestamp': const TimestampConverter().toJson(
        instance.consentTimestamp,
      ),
      'createdAt': const TimestampConverter().toJson(instance.createdAt),
    };
