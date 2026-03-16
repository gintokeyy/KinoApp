import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/auth_token.dart';

abstract class AuthRepo {
  String getAuthUrl();

  Future<Either<Failure, AuthToken>> handleCallback(Uri callbackUri);
  Future<Either<Failure, AuthToken?>> getStoredToken();
  Future<Either<Failure, void>> logout();
}
