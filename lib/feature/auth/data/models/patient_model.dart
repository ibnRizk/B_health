class Patientt {
  final int code;
  final String userName;
  final String customCode;
  final String fullnameAr;
  final String fullnameEn;
  final int confirmedUser;
  final String securityQuestion;
  final String answer;
  final int gender;
  final int branchId;
  final int accountId;
  final int? contractId;
  final String addressAr;
  final String addresEn;
  final String birthDate;
  final String mobile;
  final String? contractAr;
  final String? contractEn;
  final int identityType;
  final String identityValue;
  final int age;
  final String image;
  final String smsCode;

  Patientt({
    required this.code,
    required this.userName,
    required this.customCode,
    required this.fullnameAr,
    required this.fullnameEn,
    required this.confirmedUser,
    required this.securityQuestion,
    required this.answer,
    required this.gender,
    required this.branchId,
    required this.accountId,
    this.contractId,
    required this.addressAr,
    required this.addresEn,
    required this.birthDate,
    required this.mobile,
    this.contractAr,
    this.contractEn,
    required this.identityType,
    required this.identityValue,
    required this.age,
    required this.image,
    required this.smsCode,
  });

  factory Patientt.fromJson(Map<String, dynamic> json) {
    return Patientt(
      code: json['code'],
      userName: json['userName'],
      customCode: json['customCode'],
      fullnameAr: json['fullnameAr'],
      fullnameEn: json['fullnameEn'],
      confirmedUser: json['confirmedUser'],
      securityQuestion: json['securityQuestion'],
      answer: json['answer'],
      gender: json['gender'],
      branchId: json['branchId'],
      accountId: json['accountId'],
      contractId: json['contractId'],
      addressAr: json['addressAr'],
      addresEn: json['addresEn'],
      birthDate: json['birthDate'],
      mobile: json['mobile'],
      contractAr: json['contractAr'],
      contractEn: json['contractEn'],
      identityType: json['identityType'],
      identityValue: json['identityValue'],
      age: json['age'],
      image: json['image'],
      smsCode: json['smsCode'],
    );
  }
}

class LoginResponse {
  final bool success;
  final Patientt patient;

  LoginResponse({
    required this.success,
    required this.patient,
  });

  factory LoginResponse.fromJson(
    Map<String, dynamic> json,
  ) {
    return LoginResponse(
      success: json['success'],
      patient: Patientt.fromJson(json['patient']),
    );
  }
}
