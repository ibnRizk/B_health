import 'dart:convert';

int? _toInt(dynamic v) {
  if (v == null) return null;
  if (v is int) return v;
  if (v is double) return v.toInt();
  if (v is String) return int.tryParse(v);
  return null;
}

String? _toString(dynamic v) {
  if (v == null) return null;
  return v.toString();
}

/// ---------------------- SignUpRequest ----------------------
class SignUpRequest {
  final String mobile;
  final String username;
  final String password;
  final String fullNameAr;
  final String fullNameEn;
  final String fullAddressAr;
  final String identityValue;
  final String identityType;
  final String contractId;
  final String birthDate; // yyyy-MM-dd
  final int gender; // 1 male, 2 female
  final int nationalityId;
  final String job;

  SignUpRequest({
    required this.mobile,
    required this.username,
    required this.password,
    required this.fullNameAr,
    required this.fullNameEn,
    required this.fullAddressAr,
    required this.identityValue,
    required this.identityType,
    required this.contractId,
    required this.birthDate,
    required this.gender,
    required this.nationalityId,
    required this.job,
  });

  Map<String, dynamic> toJson() {
    return {
      "registerStep": -1,
      "CODE": -1,
      "MOBILE": mobile,
      "USERNAME": username,
      "PASSWORD": password,
      "FULLNAMEAR": fullNameAr,
      "fullnameEn": fullNameEn,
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

  @override
  String toString() => jsonEncode(toJson());
}

/// ---------------------- SignUpResponse & Patient ----------------------
class SignUpResponse {
  final bool success;
  final Patient? patient;
  final String? message;
  final int? messageCode;

  SignUpResponse({
    required this.success,
    this.patient,
    this.message,
    this.messageCode,
  });

  factory SignUpResponse.fromJson(
    Map<String, dynamic> json,
  ) {
    // sometimes APIs return msgData instead of message
    String? resolvedMessage;
    if (json['message'] != null) {
      resolvedMessage = _toString(json['message']);
    } else if (json['msgData'] is List &&
        (json['msgData'] as List).isNotEmpty) {
      final first = (json['msgData'] as List).first;
      resolvedMessage = _toString(
        first['msgBodyEn'] ??
            first['msgBodyAr'] ??
            first['msgBody'],
      );
    }

    return SignUpResponse(
      success: (json['success'] == true),
      patient:
          json['patient'] != null && json['patient'] is Map
          ? Patient.fromJson(
              Map<String, dynamic>.from(json['patient']),
            )
          : null,
      message: resolvedMessage,
      messageCode: _toInt(json['messageCode']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "success": success,
      "patient": patient?.toJson(),
      "message": message,
      "messageCode": messageCode,
    };
  }

  @override
  String toString() => jsonEncode(toJson());
}

class Patient {
  final int code;
  final String userName;
  final String customCode;
  final String fullnameAr;
  final String fullnameEn;
  final int confirmedUser;
  final String securityQuestion;
  final String? answer;
  final int gender;
  final int branchId;
  final int accountId;
  final int? contractId;
  final String addressAr;
  final String addresEn; // note: response key is "addresEn"
  final String birthDate; // ISO datetime string
  final String mobile;
  final String? contractAr;
  final String? contractEn;
  final int identityType;
  final String identityValue;
  final int age;
  final String smsCode;

  Patient({
    required this.code,
    required this.userName,
    required this.customCode,
    required this.fullnameAr,
    required this.fullnameEn,
    required this.confirmedUser,
    required this.securityQuestion,
    this.answer,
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
    required this.smsCode,
  });

  factory Patient.fromJson(Map<String, dynamic> json) {
    return Patient(
      code: _toInt(json['code']) ?? 0,
      userName: _toString(json['userName']) ?? '',
      customCode: _toString(json['customCode']) ?? '',
      fullnameAr: _toString(json['fullnameAr']) ?? '',
      fullnameEn: _toString(json['fullnameEn']) ?? '',
      confirmedUser: _toInt(json['confirmedUser']) ?? 0,
      securityQuestion:
          _toString(json['securityQuestion']) ?? '',
      answer: _toString(json['answer']),
      gender: _toInt(json['gender']) ?? 0,
      branchId: _toInt(json['branchId']) ?? 0,
      accountId: _toInt(json['accountId']) ?? 0,
      contractId: _toInt(json['contractId']),
      addressAr: _toString(json['addressAr']) ?? '',
      addresEn: _toString(json['addresEn']) ?? '',
      birthDate: _toString(json['birthDate']) ?? '',
      mobile: _toString(json['mobile']) ?? '',
      contractAr: _toString(json['contractAr']),
      contractEn: _toString(json['contractEn']),
      identityType: _toInt(json['identityType']) ?? 0,
      identityValue: _toString(json['identityValue']) ?? '',
      age: _toInt(json['age']) ?? 0,
      smsCode: _toString(json['smsCode']) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "code": code,
      "userName": userName,
      "customCode": customCode,
      "fullnameAr": fullnameAr,
      "fullnameEn": fullnameEn,
      "confirmedUser": confirmedUser,
      "securityQuestion": securityQuestion,
      "answer": answer,
      "gender": gender,
      "branchId": branchId,
      "accountId": accountId,
      "contractId": contractId,
      "addressAr": addressAr,
      "addresEn": addresEn,
      "birthDate": birthDate,
      "mobile": mobile,
      "contractAr": contractAr,
      "contractEn": contractEn,
      "identityType": identityType,
      "identityValue": identityValue,
      "age": age,
      "smsCode": smsCode,
    };
  }

  @override
  String toString() => jsonEncode(toJson());
}
