import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Encrypted token storage backed by Android Keystore via FlutterSecureStorage.
/// Never stores passwords or server secrets.
class SecureStorageService {
  SecureStorageService(this._storage);

  final FlutterSecureStorage _storage;

  static const String _keyAuthToken = 'assessflow_jwt_token';
  static const String _keyCachedUserJson = 'assessflow_session_user_json';

  Future<String?> readToken() => _storage.read(key: _keyAuthToken);

  Future<void> saveToken(String token) =>
      _storage.write(key: _keyAuthToken, value: token);

  Future<void> deleteToken() => _storage.delete(key: _keyAuthToken);

  Future<String?> readCachedUserJson() =>
      _storage.read(key: _keyCachedUserJson);

  Future<void> saveCachedUserJson(String json) =>
      _storage.write(key: _keyCachedUserJson, value: json);

  Future<void> clearSession() async {
    await Future.wait([
      _storage.delete(key: _keyAuthToken),
      _storage.delete(key: _keyCachedUserJson),
    ]);
  }
}

final flutterSecureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  return const FlutterSecureStorage();
});

final secureStorageServiceProvider = Provider<SecureStorageService>((ref) {
  return SecureStorageService(ref.watch(flutterSecureStorageProvider));
});
