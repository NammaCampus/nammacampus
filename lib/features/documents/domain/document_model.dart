import 'package:freezed_annotation/freezed_annotation.dart';

part 'document_model.freezed.dart';
part 'document_model.g.dart';

@freezed
class DocumentModel with _$DocumentModel {
  const factory DocumentModel({
    @Default('') String docId,
    @Default('') String universityId,
    @Default('') String courseId,
    @Default(0) int semester,
    @Default('') String subject,
    @Default('') String title,
    @Default('') String pdfUrl,
  }) = _DocumentModel;

  factory DocumentModel.fromJson(Map<String, dynamic> json) =>
      _$DocumentModelFromJson(json);
}
