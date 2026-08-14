class DocumentModel {
  final String docId;
  final String universityId;
  final String courseId;
  final int semester;
  final String subject;
  final String title;
  final String pdfUrl;

  const DocumentModel({
    this.docId = '',
    this.universityId = '',
    this.courseId = '',
    this.semester = 0,
    this.subject = '',
    this.title = '',
    this.pdfUrl = '',
  });

  Map<String, dynamic> toJson() {
    return {
      'docId': docId,
      'universityId': universityId,
      'courseId': courseId,
      'semester': semester,
      'subject': subject,
      'title': title,
      'pdfUrl': pdfUrl,
    };
  }

  factory DocumentModel.fromJson(Map<String, dynamic> json) {
    return DocumentModel(
      docId: json['docId']?.toString() ?? json['id']?.toString() ?? '',
      universityId: json['universityId']?.toString() ?? '',
      courseId: json['courseId']?.toString() ?? '',
      semester: (json['semester'] as num?)?.toInt() ?? 0,
      subject: json['subject']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      pdfUrl: json['pdfUrl']?.toString() ?? '',
    );
  }
}
