// File: lib/utils/api_exception.dart
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class ApiException implements Exception {
  String message = "";

  ApiException.emptyResponse() {
    message = "Something went wrong. Please try again later!";
  }

  ApiException.fromDioError(DioException error, BuildContext context) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.badCertificate:
        message = "Connection timed out. Please try again.";
        break;
      case DioExceptionType.badResponse:
        message = "Server error: ${error.response?.statusCode ?? 'Unknown'}";
        break;
      case DioExceptionType.cancel:
        message = "Request cancelled.";
        break;
      case DioExceptionType.connectionError:
      case DioExceptionType.unknown:
        message = "No internet connection.";
        break;
    }
  }

  @override
  String toString() => message;
}
