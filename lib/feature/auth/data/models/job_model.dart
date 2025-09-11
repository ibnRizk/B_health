class JobModel {
  final int code;
  final String nameAr;
  final String nameEn;

  JobModel({
    required this.code,
    required this.nameAr,
    required this.nameEn,
  });

  factory JobModel.fromJson(Map<String, dynamic> json) {
    return JobModel(
      code: json['code'] ?? 0,
      nameAr: json['nameAr'] ?? '',
      nameEn: json['nameEn'] ?? '',
    );
  }
}
