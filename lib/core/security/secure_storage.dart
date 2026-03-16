import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../constants/app_constants.dart';

class SecureStorage {
  final FlutterSecureStorage _storage;

  SecureStorage()
      : _storage = const FlutterSecureStorage(
            aOptions: AndroidOptions(encryptedSharedPreferences: true),
            iOptions:
                IOSOptions(accessibility: KeychainAccessibility.first_unlock));

  Future<void> saveAccessToken(String token, {int? expiryTime}) async {
    await _storage.write(key: AppConstants.accessTokenKey, value: token);
    if (expiryTime != null) {
      final expiry =
          DateTime.now().add(Duration(seconds: expiryTime)).toIso8601String();
      await _storage.write(key: AppConstants.tokenExpiryKey, value: expiry);
    }
  }

  Future<String?> getAccessToken() async {
    final token = await _storage.read(key: AppConstants.accessTokenKey);
    if (token == null) {
      return null;
    }
    final expiryString = await _storage.read(key: AppConstants.tokenExpiryKey);
    if (expiryString != null) {
      final expiry = DateTime.parse(expiryString);
      if (DateTime.now().isAfter(expiry)) {
        await _storage.deleteAll();
        return null;
      }
    }
    return token;
  }

  Future<bool> validToken() async {
    return await getAccessToken() != null;
  }

  Future<void> logout() async {
    await _storage.deleteAll();
  }
}
