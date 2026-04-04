import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object> get props {
    return [];
  }
}

class AuthCheckRequested extends AuthEvent {
  const AuthCheckRequested();
}

class AuthLoginRequested extends AuthEvent {
  const AuthLoginRequested();
}

class AuthCallback extends AuthEvent {
  final Uri callbackUri;
  const AuthCallback(this.callbackUri);

  @override
  List<Object> get props {
    return [callbackUri];
  }
}

class AuthLogoutRequested extends AuthEvent {
  const AuthLogoutRequested();
}


