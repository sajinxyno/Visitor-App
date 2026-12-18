
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenStorage {
  final FlutterSecureStorage _storage =
  const FlutterSecureStorage();

  // Save authentication token
  Future<void> saveToken(String token) async {
    await _storage.write(
      key: 'auth_token',
      value: token,
    );
  }

  // Retrieve authentication token
  Future<String?> getToken() async {
    return await _storage.read(key: 'auth_token');
  }

  // Delete authentication token
  Future<void> clearToken() async {
    await _storage.delete(key: 'auth_token');
  }
}
