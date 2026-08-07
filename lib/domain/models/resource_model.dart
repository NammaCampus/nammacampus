import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../core/utils/timestamp_converter.dart';
import 'resource_category.dart';

part 'resource_model.freezed.dart';
part 'resource_model.g.dart';

@freezed
class ResourceModel with _$ResourceModel {
  const ResourceModel._();

  const factory ResourceModel({
    required String id,
    required String title,
    required String subjectName,
    required String subjectCode,
    required ResourceCategory category,
    int? unit,
    required String fileUrl,
    required int sizeInBytes,
    @TimestampConverter() required DateTime uploadedAt,
  }) = _ResourceModel;

  /// Helper getters for backwards compatibility across existing UI components
  String get cdnUrl => fileUrl;
  String get fileType => category.name;
  DateTime get createdAt => uploadedAt;

  factory ResourceModel.fromJson(Map<String, dynamic> json) =>
      _$ResourceModelFromJson(json);

  factory ResourceModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};

    final categoryStr =
        (data['category'] as String?) ?? (data['fileType'] as String?) ?? 'note';
    final rawUploadedAt = data['uploadedAt'] ?? data['createdAt'];
    DateTime uploadedAtDate;
    if (rawUploadedAt is Timestamp) {
      uploadedAtDate = rawUploadedAt.toDate();
    } else if (rawUploadedAt is String) {
      uploadedAtDate = DateTime.tryParse(rawUploadedAt) ?? DateTime.now();
    } else {
      uploadedAtDate = DateTime.now();
    }

    return ResourceModel(
      id: doc.id,
      title: (data['title'] as String?) ?? '',
      subjectName: (data['subjectName'] as String?) ?? '',
      subjectCode: (data['subjectCode'] as String?) ?? '',
      category: ResourceCategoryExtension.fromString(categoryStr),
      unit: (data['unit'] as num?)?.toInt(),
      fileUrl:
          (data['fileUrl'] as String?) ?? (data['cdnUrl'] as String?) ?? '',
      sizeInBytes: (data['sizeInBytes'] as num?)?.toInt() ?? 0,
      uploadedAt: uploadedAtDate,
    );
  }
}
