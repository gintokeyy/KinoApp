import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';
import '../domain/use_cases/callback.dart';
import '../domain/use_cases/checkauth.dart';
import '../domain/use_cases/getauth_url.dart';
import '../domain/use_cases/logout.dart';
import '../presentation/bloc/auth_event.dart';
import '../presentation/bloc/auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final GetAuthUrl getAuthUrl;
  final HandleCallback handleCallback;
  final CheckAuth checkAuthUserCase;
  final Logout logout;

  AuthBloc(
      {required this.getAuthUrl,
      required this.handleCallback,
      required this.checkAuthUserCase,
      required this.logout})
      : super(const AuthInitial()) {
    on<AuthCheckRequested>(_onCheckRequested);
    on<AuthLoginRequested>(_onLoginRequested);
    on<AuthCallback>(_onCallbackReceived);
    on<AuthLogoutRequested>(_onLogoutRequested);
  }

  Future<void> _onCheckRequested(
    AuthCheckRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    final result = await checkAuthUserCase();
    result.fold(
      (failure) => emit(const AuthUnauthenticated()),
      (token) => token != null
          ? emit(AuthAuthenticated(token))
          : emit(const AuthUnauthenticated()),
    );
  }

  Future<void> _onLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    final url = getAuthUrl();
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      emit( AuthError(message: 'Could not open AniList login page.'));
    }
  }

  Future<void> _onCallbackReceived(
    AuthCallback event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    final result = await handleCallback(event.callbackUri);
    result.fold(
      (failure) => emit(AuthError(message: failure.message)),
      (token) => emit(AuthAuthenticated(token)),
    );
  }

  Future<void> _onLogoutRequested(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    await logout();
    emit(const AuthUnauthenticated());
  }
}
