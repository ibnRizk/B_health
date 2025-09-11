class NationalityModel {
  final int code;
  final String nameAr;
  final String nameEn;

  NationalityModel({
    required this.code,
    required this.nameAr,
    required this.nameEn,
  });

  factory NationalityModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return NationalityModel(
      code: json['code'],
      nameAr: json['nameAr'],
      nameEn: json['nameEn'],
    );
  }
}
