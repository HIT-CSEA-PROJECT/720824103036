import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/errors/api_exception.dart';
import '../data/auth_repository.dart';
import '../domain/session_user.dart';

enum AuthStatus {
  unknown,
  unauthenticated,
  authenticating,
  authenticated,
}

class AuthState {
  const AuthState({
    required this.status,
    this.user,
    this.errorMessage,
  });

  final AuthStatus status;
  final SessionUser? user;
  final String? errorMessage;

  const AuthState.unknown() : this(status: AuthStatus.unknown);

  const AuthState.unauthenticated({String? errorMessage})
      : this(status: AuthStatus.unauthenticated, errorMessage: errorMessage);

  const AuthState.authenticating() : this(status: AuthStatus.authenticating);

  const AuthState.authenticated(SessionUser user)
      : this(status: AuthStatus.authenticated, user: user);

  bool get isAuthenticated =>
      status == AuthStatus.authenticated && user != null;
}

class AuthController extends Notifier<AuthState> {
  @override
  AuthState build() => const AuthState.unknown();

  AuthRepository get _repository => ref.read(authRepositoryProvider);

  Future<SessionUser?> restoreSession() async {
    try {
      final user = await _repository.restoreSession();
      if (user != null) {
        state = AuthState.authenticated(user);
        return user;
      }
      state = const AuthState.unauthenticated();
      return null;
    } catch (_) {
      state = const AuthState.unauthenticated();
      return null;
    }
  }

  Future<SessionUser?> signIn({
    required String email,
    required String password,
  }) async {
    state = const AuthState.authenticating();
    try {
      final result = await _repository.login(
        email: email,
        password: password,
      );
      state = AuthState.authenticated(result.user);
      return result.user;
    } on ApiException catch (e) {
      state = AuthState.unauthenticated(errorMessage: e.message);
      return null;
    } catch (e) {
      state = AuthState.unauthenticated(
        errorMessage: 'Unable to sign in right now. Please try again.',
      );
      return null;
    }
  }

  Future<void> signOut() async {
    await _repository.logout();
    state = const AuthState.unauthenticated();
  }

  void clearError() {
    if (state.status == AuthStatus.unauthenticated &&
        state.errorMessage != null) {
      state = const AuthState.unauthenticated();
    }
  }
}

final authControllerProvider = NotifierProvider<AuthController, AuthState>(
  AuthController.new,
);
