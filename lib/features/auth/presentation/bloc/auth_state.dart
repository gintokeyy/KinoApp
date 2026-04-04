import 'package:equatable/equatable.dart';
import '../../domain/entities/auth_token.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object> get props {
    return [];
  }
}

class AuthInitial extends AuthState {
  const AuthInitial();
}

class AuthLoading extends AuthState {
  const AuthLoading();
}

class AuthAuthenticated extends AuthState {
  final AuthToken token;
  const AuthAuthenticated(this.token);

  @override
  List<Object> get props {
    return [token];
  }
}

class AuthUnauthenticated extends AuthState {
  const AuthUnauthenticated();
}

class AuthError extends AuthState {
  final String message;

  const AuthError({required this.message});

  @override
  List<Object> get props {
    return [message];
  }
}
