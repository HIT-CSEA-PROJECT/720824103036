import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/config/app_config.dart';
import '../../../core/errors/api_exception.dart';
import '../../../core/network/api_client.dart';
import '../../../core/storage/secure_storage_service.dart';
import '../domain/session_user.dart';

class LoginResult {
  const LoginResult({
    required this.user,
    required this.token,
    this.expiresInSeconds,
  });

  final SessionUser user;
  final String token;
  final int? expiresInSeconds;
}

/// Real backend authentication repository using Bearer JWT tokens.
///
/// Connects strictly to `/api/auth/login`, `/api/auth/session`, and
/// `/api/auth/logout`. Contains zero fake logins or hardcoded credentials.
class AuthRepository {
  AuthRepository({
    required this._dio,
    required this._secureStorage,
  });

  final Dio _dio;
  final SecureStorageService _secureStorage;

  Future<LoginResult> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        AppConfig.loginPath,
        data: {
          'email': email.trim().toLowerCase(),
          'password': password,
        },
      );

      final data = response.data;
      if (data == null || data['user'] is! Map<String, dynamic>) {
        throw const ApiException(
          message: 'Unexpected response from authentication server.',
        );
      }

      final token = data['token']?.toString().trim() ?? '';
      if (token.isEmpty) {
        throw const ApiException(
          message:
              'Backend login succeeded, but no Bearer JWT token was returned. Deploy the updated mobile-auth backend to enable Android sign-in.',
        );
      }

      final user = SessionUser.fromJson(data['user'] as Map<String, dynamic>);
      final expiresIn = data['expiresIn'] is num
          ? (data['expiresIn'] as num).toInt()
          : null;

      await _secureStorage.saveToken(token);
      await _secureStorage.saveCachedUserJson(user.toRawJson());

      return LoginResult(
        user: user,
        token: token,
        expiresInSeconds: expiresIn,
      );
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }

  /// Restores and verifies the persisted JWT session against the backend.
  Future<SessionUser?> restoreSession() async {
    final token = await _secureStorage.readToken();
    if (token == null || token.isEmpty) {
      return null;
    }

    try {
      final response = await _dio.get<Map<String, dynamic>>(
        AppConfig.sessionPath,
      );
      final data = response.data;
      if (data == null || data['user'] is! Map<String, dynamic>) {
        await _secureStorage.clearSession();
        return null;
      }
      final user = SessionUser.fromJson(data['user'] as Map<String, dynamic>);
      await _secureStorage.saveCachedUserJson(user.toRawJson());
      return user;
    } on DioException catch (error) {
      final apiError = ApiException.fromDio(error);
      if (apiError.isUnauthorized) {
        await _secureStorage.clearSession();
        return null;
      }
      // If offline, fall back to cached user metadata only so UI can notify
      // the user without fabricating credentials.
      final cachedRaw = await _secureStorage.readCachedUserJson();
      if (cachedRaw != null && cachedRaw.isNotEmpty) {
        try {
          return SessionUser.fromRawJson(cachedRaw);
        } catch (_) {
          return null;
        }
      }
      return null;
    }
  }

  Future<void> logout() async {
    try {
      await _dio.post<void>(AppConfig.logoutPath);
    } catch (_) {
      // Always clear local encrypted token even if network is unavailable.
    } finally {
      await _secureStorage.clearSession();
    }
  }
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(
    dio: ref.watch(dioProvider),
    secureStorage: ref.watch(secureStorageServiceProvider),
  );
});
