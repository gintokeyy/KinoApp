import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/security/secure_storage.dart';

abstract class RemoteDataSource {
  String getAuthUrl();
  Future<Map<String, dynamic>> saveToken(Uri callbackUri);
}

class RemoteDataSourceImplement implements RemoteDataSource {
  final SecureStorage secureStorage;
  const RemoteDataSourceImplement(this.secureStorage);

  @override
  String getAuthUrl() {
    return AppConstants.anilistAuthUrl;
  }

  @override 
  Future<Map<String, dynamic>> saveToken(Uri callbackUri) async {
    final fragment = callbackUri.fragment;

    if (fragment.isEmpty) {
      throw const AuthException('No token in callback URI');
    }

    final params = Uri.splitQueryString(fragment);
    final accessToken = params['access_token'];
    final expiryTimeString = params['expires_in'];
    final tokenType = params['token_type'] ?? 'Bearer';

    if (accessToken == null || accessToken.isEmpty) {
      throw const AuthException('Access Token missing from Anilist');
    }

    final expiryTime = int.tryParse(expiryTimeString ?? '') ?? 31536000;

    await secureStorage.saveAccessToken(accessToken, expiryTime: expiryTime);

    return {
      'access_token': accessToken,
      'expires_in': expiryTime,
      'token_type': tokenType
    };
  }
}
