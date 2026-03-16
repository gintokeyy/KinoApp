import 'package:equatable/equatable.dart';

class AuthToken extends Equatable {
  final String accessToken;
  final DateTime expiryTime;
  final String tokenType;

  const AuthToken(
      {required this.accessToken,
      required this.expiryTime,
      required this.tokenType});

  bool get isExpired {
    return DateTime.now().isAfter(expiryTime);
  }

  @override
  List<Object> get props {
    return [accessToken, expiryTime, tokenType];
  }
}
