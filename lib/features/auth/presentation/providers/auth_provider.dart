import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/api/api_client.dart';
import '../../../../core/models/user.dart';
import '../../../../core/services/storage_service.dart';
import '../../data/repositories/auth_repository.dart';

// Repository provider
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(ref.watch(apiClientProvider));
});

// Auth state
class AuthState {
  final User? user;
  final String? token;
  final bool isLoading;
  final String? error;

  AuthState({
    this.user,
    this.token,
    this.isLoading = false,
    this.error,
  });

  AuthState copyWith({
    User? user,
    String? token,
    bool? isLoading,
    String? error,
  }) {
    return AuthState(
      user: user ?? this.user,
      token: token ?? this.token,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }

  bool get isAuthenticated => token != null && user != null;
}

// Auth notifier
class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _authRepository;
  final StorageService _storageService;

  AuthNotifier(this._authRepository, this._storageService)
      : super(AuthState()) {
    _loadSavedAuth();
  }

  Future<void> _loadSavedAuth() async {
    final token = await _storageService.getToken();
    if (token != null) {
      try {
        final userDataString = await _storageService.getUserData();
        if (userDataString != null) {
          final userData = jsonDecode(userDataString);
          final user = User.fromJson(userData);
          state = state.copyWith(token: token, user: user);
        } else {
          // Token exists but no user data, fetch from API
          final user = await _authRepository.getCurrentUser();
          await _storageService.saveUserData(jsonEncode(user.toJson()));
          state = state.copyWith(token: token, user: user);
        }
      } catch (e) {
        // Invalid token or error, clear storage
        await _storageService.clearToken();
        await _storageService.clearUserData();
      }
    }
  }

  Future<bool> login(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final response = await _authRepository.login(
        email: email,
        password: password,
      );
      await _storageService.saveToken(response.token);
      await _storageService.saveUserData(jsonEncode(response.user.toJson()));
      state = state.copyWith(
        user: response.user,
        token: response.token,
        isLoading: false,
      );
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
      return false;
    }
  }

  Future<void> logout() async {
    await _authRepository.logout();
    await _storageService.clearToken();
    await _storageService.clearUserData();
    state = AuthState();
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

// Auth state provider
final authStateProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(
    ref.watch(authRepositoryProvider),
    ref.watch(storageServiceProvider),
  );
});

// Convenience providers
final isAuthenticatedProvider = Provider<bool>((ref) {
  return ref.watch(authStateProvider).isAuthenticated;
});

final currentUserProvider = Provider<User?>((ref) {
  return ref.watch(authStateProvider).user;
});
