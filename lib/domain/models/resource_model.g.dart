// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resource_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ResourceModelImpl _$$ResourceModelImplFromJson(Map<String, dynamic> json) =>
    _$ResourceModelImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      subjectName: json['subjectName'] as String,
      subjectCode: json['subjectCode'] as String,
      category: $enumDecode(_$ResourceCategoryEnumMap, json['category']),
      unit: (json['unit'] as num?)?.toInt(),
      fileUrl: json['fileUrl'] as String,
      sizeInBytes: (json['sizeInBytes'] as num).toInt(),
      uploadedAt: DateTime.parse(json['uploadedAt'] as String),
    );

Map<String, dynamic> _$$ResourceModelImplToJson(_$ResourceModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'subjectName': instance.subjectName,
      'subjectCode': instance.subjectCode,
      'category': _$ResourceCategoryEnumMap[instance.category]!,
      'unit': instance.unit,
      'fileUrl': instance.fileUrl,
      'sizeInBytes': instance.sizeInBytes,
      'uploadedAt': instance.uploadedAt.toIso8601String(),
    };

const _$ResourceCategoryEnumMap = {
  ResourceCategory.syllabus: 'syllabus',
  ResourceCategory.note: 'note',
  ResourceCategory.pyq: 'pyq',
  ResourceCategory.assignment: 'assignment',
  ResourceCategory.record: 'record',
};
