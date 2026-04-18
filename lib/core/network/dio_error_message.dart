import 'dart:io';

import 'package:dio/dio.dart';

class DioErrorMessage {
  const DioErrorMessage._();

  static const String _defaultMessage =
      'Something went wrong. Please try again.';

  static String fromException(DioException exception) {
    final statusCode = exception.response?.statusCode;
    final serverMessage = _extractServerMessage(exception.response?.data);

    if (serverMessage != null && !_looksTechnical(serverMessage)) {
      return serverMessage;
    }

    if (statusCode != null) {
      final statusMessage = _messageFromStatusCode(statusCode);
      if (statusMessage != null) {
        return statusMessage;
      }
    }

    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'The request took too long. Please try again.';
      case DioExceptionType.connectionError:
        if (exception.error is SocketException) {
          return 'Unable to reach the server. Check your internet and make sure the API is running.';
        }

        return 'Unable to connect to the server. If you are using the Android emulator, verify that http://10.0.2.2/api is reachable.';
      case DioExceptionType.badCertificate:
        return 'Secure connection failed. Please try again later.';
      case DioExceptionType.badResponse:
        return serverMessage ?? _defaultMessage;
      case DioExceptionType.cancel:
        return 'Request was cancelled.';
      case DioExceptionType.unknown:
        return serverMessage ?? _defaultMessage;
    }
  }

  static String? _messageFromStatusCode(int statusCode) {
    if (statusCode >= 500) {
      return 'The server is currently unavailable. Please try again shortly.';
    }

    switch (statusCode) {
      case 400:
        return 'Invalid request. Please check your input and try again.';
      case 401:
        return 'Your session has expired. Please sign in again.';
      case 403:
        return 'You are not allowed to perform this action.';
      case 404:
        return 'Requested service was not found.';
      case 408:
        return 'The request timed out. Please try again.';
      case 409:
        return 'This action conflicts with existing data.';
      case 422:
        return 'Please review the highlighted fields and try again.';
      case 429:
        return 'Too many attempts. Please wait a moment and try again.';
      default:
        return null;
    }
  }

  static String? _extractServerMessage(dynamic data) {
    if (data is Map) {
      final message = data['message'];
      if (message is String && message.trim().isNotEmpty) {
        return message.trim();
      }

      final validationMessage = _extractValidationMessage(data['errors']);
      if (validationMessage != null) {
        return validationMessage;
      }
    }

    if (data is String && data.trim().isNotEmpty) {
      final value = data.trim();
      if (value.startsWith('<!DOCTYPE html') || value.startsWith('<html')) {
        return null;
      }

      return value;
    }

    return null;
  }

  static String? _extractValidationMessage(dynamic errors) {
    if (errors is Map && errors.isNotEmpty) {
      for (final value in errors.values) {
        if (value is List && value.isNotEmpty && value.first is String) {
          final message = (value.first as String).trim();
          if (message.isNotEmpty) {
            return message;
          }
        }

        if (value is String && value.trim().isNotEmpty) {
          return value.trim();
        }
      }
    }

    if (errors is List && errors.isNotEmpty && errors.first is String) {
      final message = (errors.first as String).trim();
      if (message.isNotEmpty) {
        return message;
      }
    }

    return null;
  }

  static bool _looksTechnical(String message) {
    final value = message.toLowerCase();

    const technicalPatterns = [
      'sqlstate',
      'syntax error',
      'stack trace',
      'undefined',
      'exception',
      '<!doctype html',
      '<html',
      'server error',
      'vendor/laravel',
    ];

    return technicalPatterns.any(value.contains);
  }
}
