import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';

// Gives the whole app access to one AuthService instance
final authServiceProvider = Provider<AuthService>((ref) => AuthService());

// Holds the currently logged-in user (null = logged out)
class AuthNotifier extends StateNotifier<AppUser?> {
  AuthNotifier(this._authService) : super(null);

  final AuthService _authService;

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
    required String role,
  }) async {
    state = await _authService.signUp(
      name: name,
      email: email,
      password: password,
      role: role,
    );
  }

  Future<void> logIn({
    required String email,
    required String password,
  }) async {
    state = await _authService.logIn(email: email, password: password);
  }

  Future<void> logOut() async {
    await _authService.logOut();
    state = null;
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AppUser?>((ref) {
  return AuthNotifier(ref.watch(authServiceProvider));
});