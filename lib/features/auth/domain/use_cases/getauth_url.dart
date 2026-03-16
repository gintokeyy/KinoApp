import '../repos/auth_repo.dart';

class GetAuthUrl {
  final AuthRepo repo;
  const GetAuthUrl(this.repo);
  String call() {
    return repo.getAuthUrl();
  }
}
