// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DocumentModelImpl _$$DocumentModelImplFromJson(Map<String, dynamic> json) =>
    _$DocumentModelImpl(
      docId: json['docId'] as String? ?? '',
      universityId: json['universityId'] as String? ?? '',
      courseId: json['courseId'] as String? ?? '',
      semester: (json['semester'] as num?)?.toInt() ?? 0,
      subject: json['subject'] as String? ?? '',
      title: json['title'] as String? ?? '',
      pdfUrl: json['pdfUrl'] as String? ?? '',
    );

Map<String, dynamic> _$$DocumentModelImplToJson(_$DocumentModelImpl instance) =>
    <String, dynamic>{
      'docId': instance.docId,
      'universityId': instance.universityId,
      'courseId': instance.courseId,
      'semester': instance.semester,
      'subject': instance.subject,
      'title': instance.title,
      'pdfUrl': instance.pdfUrl,
    };
