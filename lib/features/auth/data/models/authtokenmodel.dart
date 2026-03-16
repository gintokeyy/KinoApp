import '../../domain/entities/auth_token.dart';

class AuthTokenModel extends AuthToken {
  AuthTokenModel(
      {required super.accessToken,
      required super.expiryTime,
      required super.tokenType});

  factory AuthTokenModel.fromMap(Map<String, dynamic> map) {
    final expiryTime = map['expires_in'] as int? ?? 31536000;
    return AuthTokenModel(
      accessToken: map['access_token'],
      expiryTime: DateTime.now().add(Duration(seconds: expiryTime)),
      tokenType: map['token_type'] as String? ?? 'Bearer',
    );
  }

  AuthToken toEntity() {
    return AuthToken(
        accessToken: accessToken, 
        expiryTime: expiryTime, 
        tokenType: tokenType);
  }
}
