import 'package:cloud_firestore/cloud_firestore.dart';

class UniversityModel {
  final String universityId;
  final String name;
  final String logoUrl;
  final List<String> courses;

  const UniversityModel({
    this.universityId = '',
    this.name = '',
    this.logoUrl = '',
    this.courses = const [],
  });

  String get id => universityId;

  Map<String, dynamic> toJson() {
    return {
      'universityId': universityId,
      'name': name,
      'logoUrl': logoUrl,
      'courses': courses,
    };
  }

  factory UniversityModel.fromJson(Map<String, dynamic> json) {
    return UniversityModel(
      universityId:
          json['universityId']?.toString() ?? json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      logoUrl:
          json['logoUrl']?.toString() ?? json['logo_url']?.toString() ?? '',
      courses: (json['courses'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
    );
  }

  factory UniversityModel.fromFirestore(
      DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? {};
    final rawId = data['universityId']?.toString() ?? data['id']?.toString();
    final finalId = (rawId != null && rawId.isNotEmpty) ? rawId : doc.id;

    return UniversityModel(
      universityId: finalId,
      name: data['name']?.toString() ?? '',
      logoUrl:
          data['logoUrl']?.toString() ?? data['logo_url']?.toString() ?? '',
      courses: (data['courses'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
    );
  }
}
