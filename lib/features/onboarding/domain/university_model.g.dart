// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'university_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UniversityModelImpl _$$UniversityModelImplFromJson(
  Map<String, dynamic> json,
) => _$UniversityModelImpl(
  universityId: json['universityId'] as String? ?? '',
  name: json['name'] as String? ?? '',
  logoUrl: json['logoUrl'] as String? ?? '',
  courses:
      (json['courses'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
);

Map<String, dynamic> _$$UniversityModelImplToJson(
  _$UniversityModelImpl instance,
) => <String, dynamic>{
  'universityId': instance.universityId,
  'name': instance.name,
  'logoUrl': instance.logoUrl,
  'courses': instance.courses,
};
