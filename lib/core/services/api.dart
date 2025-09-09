import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart';

import '../../feature/auth/data/models/patient_model.dart';
import '../../feature/auth/data/models/register_patient_model.dart';

class ApiServices {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: "http://196.218.112.164/api/v1",
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {"Content-Type": "application/json"},
    ),
  );

  Future<LoginResponse> login({
    required String identityValue,
    required String mobile,
  }) async {
    try {
      final response = await _dio.post(
        "/Mob/PortalLogin",
        data: {
          "identityValue": identityValue,
          "mobile": mobile,
        },
      );

      if (response.statusCode == 200) {
        return LoginResponse.fromJson(response.data);
      } else {
        throw Exception(
          "Login failed with status ${response.statusCode}",
        );
      }
    } catch (e) {
      throw Exception("Login error: $e");
    }
  }

  Future<RegisterResponse> register(
    PatientRegisterRequest request,
  ) async {
    try {
      final response = await _dio.post(
        "/Mob/sendActivationCode",
        data: request.toJson(),
      );

      if (response.statusCode == 200) {
        return RegisterResponse.fromJson(response.data);
      } else {
        throw Exception(
          "Register failed: ${response.statusCode}",
        );
      }
    } catch (e) {
      throw Exception("Register error: $e");
    }
  }
}
