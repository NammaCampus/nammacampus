import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/utils/timestamp_converter.dart';

part 'resource_model.freezed.dart';
part 'resource_model.g.dart';

@freezed
class ResourceModel with _$ResourceModel {
  const factory ResourceModel({
    required String id,
    required String title,
    String? description,
    required String cdnUrl,
    required String fileType,
    required String universityId,
    required String course,
    required int semester,
    required String subjectName,
    required String uploadedBy,
    required bool hasAcceptedTerms,
    @TimestampConverter() DateTime? consentTimestamp,
    @TimestampConverter() DateTime? createdAt,
  }) = _ResourceModel;

  factory ResourceModel.fromJson(Map<String, dynamic> json) =>
      _$ResourceModelFromJson(json);

  factory ResourceModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    return ResourceModel.fromJson({
      'id': doc.id,
      ...data,
    });
  }
}
