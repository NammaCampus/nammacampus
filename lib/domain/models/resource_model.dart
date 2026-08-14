import 'package:cloud_firestore/cloud_firestore.dart';
import 'resource_category.dart';

class ResourceModel {
  final String id;
  final String title;
  final String subjectName;
  final String subjectCode;
  final ResourceCategory category;
  final int? unit;
  final String fileUrl;
  final int sizeInBytes;
  final DateTime uploadedAt;

  const ResourceModel({
    required this.id,
    required this.title,
    required this.subjectName,
    required this.subjectCode,
    required this.category,
    this.unit,
    required this.fileUrl,
    required this.sizeInBytes,
    required this.uploadedAt,
  });

  String get cdnUrl => fileUrl;
  String get fileType => category.name;
  DateTime get createdAt => uploadedAt;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subjectName': subjectName,
      'subjectCode': subjectCode,
      'category': category.name,
      'unit': unit,
      'fileUrl': fileUrl,
      'sizeInBytes': sizeInBytes,
      'uploadedAt': Timestamp.fromDate(uploadedAt),
    };
  }

  factory ResourceModel.fromJson(Map<String, dynamic> json) {
    final categoryStr = (json['category'] as String?) ??
        (json['fileType'] as String?) ??
        'note';
    final rawUploadedAt = json['uploadedAt'] ?? json['createdAt'];
    DateTime uploadedAtDate;
    if (rawUploadedAt is Timestamp) {
      uploadedAtDate = rawUploadedAt.toDate();
    } else if (rawUploadedAt is String) {
      uploadedAtDate = DateTime.tryParse(rawUploadedAt) ?? DateTime.now();
    } else {
      uploadedAtDate = DateTime.now();
    }

    return ResourceModel(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      subjectName: json['subjectName']?.toString() ?? '',
      subjectCode: json['subjectCode']?.toString() ?? '',
      category: ResourceCategoryExtension.fromString(categoryStr),
      unit: (json['unit'] as num?)?.toInt(),
      fileUrl:
          (json['fileUrl'] as String?) ?? (json['cdnUrl'] as String?) ?? '',
      sizeInBytes: (json['sizeInBytes'] as num?)?.toInt() ?? 0,
      uploadedAt: uploadedAtDate,
    );
  }

  factory ResourceModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    final map = Map<String, dynamic>.from(data);
    map['id'] = doc.id;
    return ResourceModel.fromJson(map);
  }
}
