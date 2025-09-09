class PatientRegisterRequest {
  final int registerStep; // -1 ثابت
  final int code; // -1 ثابت
  final String mobile;
  final String username;
  final String password;
  final String fullnameAr;
  final String fullnameEn;
  final String fullAddressAr;
  final String identityValue;
  final String identityType;
  final String contractId; // "1" default
  final String birthDate; // "1970-01-22"
  final int gender; // 1 أو 2
  final int nationalityId; // مثلا 63
  final String job; // مثلا "1"

  PatientRegisterRequest({
    this.registerStep = -1,
    this.code = -1,
    required this.mobile,
    required this.username,
    required this.password,
    required this.fullnameAr,
    this.fullnameEn = "",
    required this.fullAddressAr,
    required this.identityValue,
    this.identityType = "",
    this.contractId = "1",
    required this.birthDate,
    required this.gender,
    required this.nationalityId,
    required this.job,
  });

  Map<String, dynamic> toJson() {
    return {
      "registerStep": registerStep,
      "CODE": code,
      "MOBILE": mobile,
      "USERNAME": username,
      "PASSWORD": password,
      "FULLNAMEAR": fullnameAr,
      "fullnameEn": fullnameEn,
      "FULLADDRESSAR": fullAddressAr,
      "IDENTITYVALUE": identityValue,
      "IDENTITYTYPE": identityType,
      "contractId": contractId,
      "birthDate": birthDate,
      "gender": gender,
      "nationalityId": nationalityId,
      "job": job,
    };
  }
}

class RegisterResponse {
  final bool success;
  final String message;
  final int messageCode;

  RegisterResponse({
    required this.success,
    required this.message,
    required this.messageCode,
  });

  factory RegisterResponse.fromJson(
    Map<String, dynamic> json,
  ) {
    return RegisterResponse(
      success: json['success'],
      message: json['message'],
      messageCode: json['messageCode'],
    );
  }
}
