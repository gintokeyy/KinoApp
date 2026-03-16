import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../repos/auth_repo.dart';

class Logout {
  final AuthRepo repo;
  const Logout(this.repo);

  Future<Either<Failure, void>> call() {
    return repo.logout();
  }
}
