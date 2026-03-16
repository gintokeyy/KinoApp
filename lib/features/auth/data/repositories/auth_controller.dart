import 'package:dartz/dartz.dart';
import 'package:kino/features/auth/data/datasources/remote_datasource.dart';
import 'package:kino/features/auth/domain/repos/auth_repo.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/security/secure_storage.dart';
import '../../domain/entities/auth_token.dart';
import '../../data/models/authtokenmodel.dart';

class AuthController implements AuthRepo {
  final RemoteDataSource remoteDataSource;
  final SecureStorage secureStorage;

  const AuthController(this.remoteDataSource, this.secureStorage);

  @override
  String getAuthUrl() => remoteDataSource.getAuthUrl();

  @override
  Future<Either<Failure, AuthToken>> handleCallback(Uri callbackUri) async {
    try {
      final tokenMap = await remoteDataSource.saveToken(callbackUri);
      final model = AuthTokenModel.fromMap(tokenMap);
      return Right(model.toEntity());
    } on AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } catch (e) {
      return Left(AuthFailure('Unexpected error during authentication: $e'));
    }
  }

  @override
  Future<Either<Failure, AuthToken?>> getStoredToken() async {
    try {
      final token = await secureStorage.getAccessToken();
      if (token == null) return const Right(null);

      final authToken = AuthToken(
        accessToken: token,
        expiryTime: DateTime.now().add(const Duration(days: 365)),
        tokenType: 'Bearer',
      );
      return Right(authToken);
    } catch (e) {
      return Left(CacheFailure('Failed to retrieve stored token: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await secureStorage.logout();
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure('Failed to clear session: $e'));
    }
  }
}
