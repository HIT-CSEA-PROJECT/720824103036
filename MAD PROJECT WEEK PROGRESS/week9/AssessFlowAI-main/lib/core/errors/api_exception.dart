import 'package:dio/dio.dart';

/// Typed exception for REST API and authentication failures.
class ApiException implements Exception {
  const ApiException({
    required this.message,
    this.statusCode,
    this.isUnauthorized = false,
    this.isNetworkError = false,
  });

  final String message;
  final int? statusCode;
  final bool isUnauthorized;
  final bool isNetworkError;

  factory ApiException.fromDio(DioException error) {
    final status = error.response?.statusCode;
    final data = error.response?.data;
    String? serverMessage;
    if (data is Map<String, dynamic>) {
      final err = data['error'];
      if (err is String && err.trim().isNotEmpty) {
        serverMessage = err.trim();
      }
    }

    if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.sendTimeout ||
        error.type == DioExceptionType.receiveTimeout) {
      return const ApiException(
        message: 'Connection timed out. Please check your internet connection.',
        isNetworkError: true,
      );
    }

    if (error.type == DioExceptionType.connectionError) {
      return const ApiException(
        message: 'Unable to reach AssessFlowAI server. Check your network.',
        isNetworkError: true,
      );
    }

    if (status == 401) {
      return ApiException(
        message: serverMessage ?? 'Your session has expired. Please sign in again.',
        statusCode: 401,
        isUnauthorized: true,
      );
    }

    if (status == 403) {
      return ApiException(
        message: serverMessage ?? 'You do not have permission to access this resource.',
        statusCode: 403,
      );
    }

    if (status == 503) {
      return ApiException(
        message: serverMessage ?? 'Service is temporarily unavailable.',
        statusCode: 503,
      );
    }

    return ApiException(
      message: serverMessage ?? 'Request failed (${status ?? 'network error'}).',
      statusCode: status,
    );
  }

  @override
  String toString() => message;
}
