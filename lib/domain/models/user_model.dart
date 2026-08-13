import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/utils/course_utils.dart';
import '../../core/utils/timestamp_converter.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required String uid,
    required String email,
    String? displayName,
    String? photoUrl,
    String? universityId,
    String? course,
    String? courseId,
    @Default('2022') String? syllabusScheme,
    int? semester,
    @Default(false) bool isOnboardingComplete,
    @TimestampConverter() DateTime? createdAt,
    @TimestampConverter() DateTime? updatedAt,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    final map = Map<String, dynamic>.from(data);
    map['uid'] = doc.id;

    final rawCourse = map['course']?.toString();
    final rawCourseId = map['courseId']?.toString() ?? map['course_id']?.toString();

    if (rawCourse != null && rawCourse.isNotEmpty) {
      map['courseId'] = CourseUtils.normalizeCourseId(rawCourse);
      map['course'] = rawCourse;
    } else if (rawCourseId != null && rawCourseId.isNotEmpty) {
      map['courseId'] = CourseUtils.normalizeCourseId(rawCourseId);
      map['course'] = CourseUtils.getDisplayName(rawCourseId);
    }

    if (map['semester'] is String) {
      map['semester'] = int.tryParse(map['semester']) ?? 0;
    }
    return UserModel.fromJson(map);
  }
}
