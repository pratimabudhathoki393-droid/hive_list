// File: lib/utils/api_helpers.dart

// ignore_for_file: use_build_context_synchronously

import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:ns_devil/core/constants/api_constants.dart';
import 'package:ns_devil/core/utils/api_exception.dart';
import 'package:ns_devil/core/utils/token_storage.dart';

class ApiHelpers {
  static final Dio dio = Dio();

  //______________________ "BUILD HEADERS"_________________________________________
  static Map<String, String> _buildHeaders({
    required String accessToken,
    String? contentType,
    String? acceptHeader,
  }) {
    return {
      HttpHeaders.authorizationHeader: "Bearer $accessToken",
      HttpHeaders.contentTypeHeader: contentType ?? "application/json",
      HttpHeaders.acceptHeader: acceptHeader ?? "application/json",
    };
  }

  //______________________ "GET API CALL"_________________________________________
  // static Future<Response> get({
  //   required String path,
  //   required BuildContext context,
  //   String? acceptHeader,
  //   Map<String, dynamic> queryParms = const {},
  // }) async {
  //   try {
  //     final String accessToken = TokenStorage.getToken();
  //     log("GET ➔ ${ApiConstants.baseUrl + path}");
  //     log("Query Params ➔ $queryParms");

  //     final response = await dio.get(
  //       ApiConstants.baseUrl + path,
  //       queryParameters: queryParms,
  //       options: Options(
  //           headers: _buildHeaders(
  //               accessToken: accessToken, acceptHeader: acceptHeader)),
  //     );

  //     log("Response ➔ ${response.data}");
  //     if (response.data == null || response.data is String) {
  //       throw ApiException.emptyResponse();
  //     }
  //     return response;
  //   } on DioException catch (error) {
  //     log("GET DioError ➔ ${error.type}");
  //     throw ApiException.fromDioError(error, context);
  //   }
  // }

  static Future<Map<String, dynamic>> get({
    required String path,
    required BuildContext context,
    String? acceptHeader,
    Map<String, dynamic> queryParms = const {},
  }) async {
    try {
      final String accessToken = TokenStorage.getToken();
      log("GET ➔ ${ApiConstants.baseUrl + path}");
      log("Query Params ➔ $queryParms");

      final response = await dio.get(
        ApiConstants.baseUrl + path,
        queryParameters: queryParms,
        options: Options(
          headers: _buildHeaders(
            accessToken: accessToken,
            acceptHeader: acceptHeader,
          ),
        ),
      );

      log("Response ➔ ${response.data}");
      if (response.data == null || response.data is String) {
        throw ApiException.emptyResponse();
      }

      // ✅ return parsed JSON (so service gets a Map, not Response)
      return response.data as Map<String, dynamic>;
    } on DioException catch (error) {
      log("GET DioError ➔ ${error.type}");
      throw ApiException.fromDioError(error, context);
    }
  }

  //______________________ "POST API CALL"_________________________________________
  static Future<Response> post({
    required String path,
    required BuildContext context,
    String? contentType,
    Map<String, dynamic> queryParms = const {},
    required dynamic body,
  }) async {
    try {
      final String accessToken = TokenStorage.getToken();
      final String fullUrl = ApiConstants.baseUrl + path;
      log("POST ➔ $fullUrl");
      log("Body ➔ $body");

      final response = await dio.post(
        fullUrl,
        queryParameters: queryParms,
        data: body,
        options: Options(
          headers:
              _buildHeaders(accessToken: accessToken, contentType: contentType),
          validateStatus: (status) {
            return status != null && status < 500;
          },
        ),
      );
      log("Status Code ➔ ${response.statusCode}");
      log("Response is ➔ ${response.data}");
      if (response.statusCode == 307) {
        log("Redirect Location ➔ ${response.headers.value('location')}");
      }

      if (response.data == null) {
        throw ApiException.emptyResponse();
      }
      return response;
    } on DioException catch (error) {
      log("POST DioError ➔ ${error.type}");
      log("Status Code ➔ ${error.response?.statusCode}");
      log("Redirect Location ➔ ${error.response?.headers.value('location')}");
      log("Error Message ➔ ${error.message}");
      throw ApiException.fromDioError(error, context);
    }
  }

  //______________________ "PATCH API CALL"_________________________________________
  static Future<Response> patch({
    required String path,
    required BuildContext context,
    String? contentType,
    Map<String, dynamic> queryParms = const {},
    required dynamic body,
  }) async {
    try {
      final String accessToken = TokenStorage.getToken();
      log("PATCH ➔ ${ApiConstants.baseUrl + path}");
      log("Body ➔ $body");

      final response = await dio.patch(
        ApiConstants.baseUrl + path,
        queryParameters: queryParms,
        data: body,
        options: Options(
            headers: _buildHeaders(
                accessToken: accessToken, contentType: contentType)),
      );

      log("Response ➔ ${response.data}");
      if (response.data == null) {
        throw ApiException.emptyResponse();
      }
      return response;
    } on DioException catch (error) {
      log("PATCH DioError ➔ ${error.type}");
      throw ApiException.fromDioError(error, context);
    }
  }

  //______________________ "DELETE API CALL"_________________________________________
  static Future<Response> delete({
    required String path,
    required BuildContext context,
    String? contentType,
    Map<String, dynamic> queryParms = const {},
  }) async {
    try {
      final String accessToken = TokenStorage.getToken();
      log("DELETE ➔ ${ApiConstants.baseUrl + path}");

      final response = await dio.delete(
        ApiConstants.baseUrl + path,
        queryParameters: queryParms,
        options: Options(
            headers: _buildHeaders(
                accessToken: accessToken, contentType: contentType)),
      );

      log("Response ➔ ${response.data}");
      if (response.data == null) {
        throw ApiException.emptyResponse();
      }
      return response;
    } on DioException catch (error) {
      log("DELETE DioError ➔ ${error.type}");
      throw ApiException.fromDioError(error, context);
    }
  }

  //______________________ "GET FULLURL CALL"_________________________________________
  static Future<Response> getFullUrl({
    required String fullUrl,
    String? acceptHeader,
  }) async {
    try {
      final response = await dio.get(
        fullUrl,
        options: Options(
          headers: {
            HttpHeaders.contentTypeHeader: "application/json",
            HttpHeaders.acceptHeader: acceptHeader ?? "application/json",
          },
        ),
      );

      log("FULL URL GET ➔ $fullUrl");
      log("Response ➔ ${response.data}");
      return response;
    } on DioException {
      log("FULL URL DioError ➔ \${error.type}");
      rethrow;
    }
  }
}
