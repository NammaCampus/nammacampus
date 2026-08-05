import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'university_model.freezed.dart';
part 'university_model.g.dart';

@freezed
class UniversityModel with _$UniversityModel {
  const factory UniversityModel({
    @Default('') String universityId,
    @Default('') String name,
    @Default('') String logoUrl,
    @Default([]) List<String> courses,
  }) = _UniversityModel;

  const UniversityModel._();

  String get id => universityId;

  factory UniversityModel.fromJson(Map<String, dynamic> json) =>
      _$UniversityModelFromJson(json);

  factory UniversityModel.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? {};
    final docId = doc.id;
    final rawId = data['universityId']?.toString() ?? data['id']?.toString();
    final finalId = (rawId != null && rawId.isNotEmpty) ? rawId : docId;

    return UniversityModel(
      universityId: finalId,
      name: data['name']?.toString() ?? '',
      logoUrl: data['logoUrl']?.toString() ?? data['logo_url']?.toString() ?? '',
      courses: (data['courses'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
    );
  }
}
