import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:health/feature/auth/data/models/contract_model.dart';
import 'package:health/feature/auth/data/models/job_model.dart';
import 'package:health/feature/auth/data/models/nationality_model.dart';
import 'package:http/http.dart' as http;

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

  Future<SignUpResponse> signUp(
    SignUpRequest request,
  ) async {
    final url = Uri.parse(
      'http://196.218.112.164/api/v1/Mob/sendActivationCode',
    );

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",

        "Authorization":
            "Basic U2VjbG9naW5JZC8xLEJyYW5jaElkLzEsbGluay8zMTI2LFdvcmtGbG93UGF0aC8sRm9yRGVidWcvbnVsbCxBY2NvdW50SWQvMSxCcmFuY2hlc0Fyci8xXzE5XzE3XyxNb2R1bGVJZC8zOQ==",
      },
      body: jsonEncode(request.toJson()),
    );

    print("📤 Request Body: ${request.toJson()}");
    print("📥 Response Status: ${response.statusCode}");
    print("📥 Response Body: ${response.body}");

    if (response.statusCode == 200) {
      return SignUpResponse.fromJson(
        jsonDecode(response.body),
      );
    } else {
      throw Exception(
        "❌ Sign Up failed with status: ${response.statusCode}, body: ${response.body}",
      );
    }
  }

  // Future<SignUpResponse> signUp(
  //   SignUpRequest request,
  // ) async {
  //   final url = Uri.parse(
  //     'http://196.218.112.164/api/v1/Mob/sendActivationCode',
  //   );

  //   final headers = {
  //     'Content-Type': 'application/json',
  //     'Authorization':
  //         'Basic U2VjbG9naW5JZC8xLEJyYW5jaElkLzEsbGluay8zMTI2LFdvcmtGbG93UGF0aC8sRm9yRGVidWcvbnVsbCxBY2NvdW50SWQvMSxCcmFuY2hlc0Fyci8xXzE5XzE3XyxNb2R1bGVJZC8zOQ==',
  //   };

  //   final response = await http.post(
  //     url,
  //     headers: headers,
  //     body: jsonEncode(request.toJson()),
  //   );

  //   if (response.statusCode == 200) {
  //     return SignUpResponse.fromJson(
  //       jsonDecode(response.body),
  //     );
  //   } else {
  //     throw Exception(
  //       'خطأ في التسجيل: ${response.statusCode}',
  //     );
  //   }
  // }

  Future<List<dynamic>> fetchNationalities() async {
    final url = Uri.parse(
      "http://196.218.112.164/api/v1/FastSearch",
    );

    final body = {"appCode": 1013};

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization":
            "Basic U2VjbG9naW5JZC8xLEJyYW5jaElkLzEsbGluay8zMTI2LFdvcmtGbG93UGF0aC8sRm9yRGVidWcvbnVsbCxBY2NvdW50SWQvMSxCcmFuY2hlc0Fyci8xXzE5XzE3XyxNb2R1bGVJZC8zOQ==",
      },
      body: jsonEncode(body),
    );

    if (response.statusCode == 200) {
      final jsonResponse = jsonDecode(response.body);

      if (jsonResponse["data"] != null) {
        final data = jsonResponse["data"] as List;

        return data;
      } else {
        return [];
      }
    } else {
      throw Exception(
        "❌ Failed with status: ${response.statusCode}",
      );
    }
  }

  static const String _authHeader =
      "Basic U2VjbG9naW5JZC8xLEJyYW5jaElkLzEsbGluay8zMTI2LFdvcmtGbG93UGF0aC8sRm9yRGVidWcvbnVsbCxBY2NvdW50SWQvMSxCcmFuY2hlc0Fyci8xXzE5XzE3XyxNb2R1bGVJZC8zOQ==";

  Future<List<JobModel>> fetchJobs() async {
    try {
      final response = await http.post(
        Uri.parse(
          'http://196.218.112.164/api/v1/FastSearch',
        ),
        headers: {
          "Content-Type": "application/json",
          "Authorization":
              "Basic U2VjbG9naW5JZC8xLEJyYW5jaElkLzEsbGluay8zMTI2LFdvcmtGbG93UGF0aC8sRm9yRGVidWcvbnVsbCxBY2NvdW50SWQvMSxCcmFuY2hlc0Fyci8xXzE5XzE3XyxNb2R1bGVJZC8zOQ==",
        },
        body: jsonEncode({
          "appCode": 126,
          "jsonObject": "{\"NphiesCodes\":1}",
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List jobs = data['data'];
        return jobs
            .map((e) => JobModel.fromJson(e))
            .toList();
      } else {
        throw Exception("Failed to load jobs");
      }
    } catch (e) {
      print("❌ Error: $e");
      return [];
    }
  }

  static Future<List<Contract>> fetchContracts() async {
    final url = Uri.parse(
      'http://196.218.112.164/api/v1/FastSearch',
    );

    final headers = {
      "Content-Type": "application/json",
      "Authorization": _authHeader,
    };

    final body = {
      "appCode": 1040,
      "jsonObject": "{\"NphiesCodes\":1}",
    };

    final response = await http.post(
      url,
      headers: headers,
      body: jsonEncode(body),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonResp = jsonDecode(
        response.body,
      );

      final List<dynamic>? dataList =
          (jsonResp['data'] is List)
          ? jsonResp['data'] as List<dynamic>
          : null;

      if (dataList != null && dataList.isNotEmpty) {
        final contracts = dataList
            .map(
              (e) => Contract.fromJson(
                e as Map<String, dynamic>,
              ),
            )
            .toList();

        return contracts;
      } else {
        return [];
      }
    } else {
      throw Exception(
        "Failed to load contracts. status: ${response.statusCode}",
      );
    }
  }
}
