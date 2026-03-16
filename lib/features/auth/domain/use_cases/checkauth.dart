import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/auth_token.dart';
import '../repos/auth_repo.dart';

class CheckAuth {
  final AuthRepo repo;
  const CheckAuth(this.repo);

  Future<Either<Failure, AuthToken?>> call() {
    return repo.getStoredToken();
  }
}
