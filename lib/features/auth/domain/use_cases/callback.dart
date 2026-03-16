import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/auth_token.dart';
import '../repos/auth_repo.dart';

class HandleCallback {
  final AuthRepo repo;
  const HandleCallback(this.repo);

  Future<Either<Failure, AuthToken>> call(Uri callbackUri) {
    return repo.handleCallback(callbackUri);
  }
}
