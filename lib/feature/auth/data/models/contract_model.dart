class Contract {
  final int code;
  final String nameAr;
  final String nameEn;
  final String? companyNameAr;
  final String? companyNameEn;

  Contract({
    required this.code,
    required this.nameAr,
    required this.nameEn,
    this.companyNameAr,
    this.companyNameEn,
  });

  factory Contract.fromJson(Map<String, dynamic> json) {
    return Contract(
      code: json['code'] ?? 0,
      nameAr: (json['nameAr'] ?? '').toString(),
      nameEn: (json['nameEn'] ?? '').toString(),
      companyNameAr: json['companyNameAr']?.toString(),
      companyNameEn: json['companyNameEn']?.toString(),
    );
  }
}
