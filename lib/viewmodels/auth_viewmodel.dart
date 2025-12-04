import 'package:flutter/material.dart';

import '../repositories/auth_repository.dart';
import '../models/user.dart';

enum AuthState { idle, busy, authenticated, unauthenticated, error }

class AuthViewModel extends ChangeNotifier {
  final AuthRepository authRepository;

  AuthViewModel({required this.authRepository}) {
    _checkToken();
  }

  AuthState _state = AuthState.idle;
  String? _error;
  User? _user;
  String? _token;

  AuthState get state => _state;
  String? get error => _error;
  User? get user => _user;
  String? get token => _token;

  void _setState(AuthState s) {
    _state = s;
    notifyListeners();
  }

  Future<void> _checkToken() async {
    _setState(AuthState.busy);
    final t = await authRepository.getToken();
    if (t == null) {
      _setState(AuthState.unauthenticated);
      return;
    }
    _token = t;
    // fetch user profile
    final res = await authRepository.me();
    if (res['success']) {
      _user = User.fromJson(res['data']);
      _setState(AuthState.authenticated);
    } else {
      _setState(AuthState.unauthenticated);
    }
  }

  Future<bool> login(String email, String password) async {
    _setState(AuthState.busy);
    final res = await authRepository.login(email, password);
    if (res['success']) {
      final data = res['data'];
      final token = data['token'];
      final userJson = data['user'];
      await authRepository.persistToken(token);
      _token = token;
      _user = User.fromJson(userJson);
      _setState(AuthState.authenticated);
      return true;
    } else {
      _error = res['message'] ?? 'Login failed';
      _setState(AuthState.error);
      return false;
    }
  }

  Future<bool> register(String name, String email, String password) async {
    _setState(AuthState.busy);
    final res = await authRepository.register(name, email, password);
    if (res['success']) {
      final data = res['data'];
      final token = data['token'];
      final userJson = data['user'];
      await authRepository.persistToken(token);
      _token = token;
      _user = User.fromJson(userJson);
      _setState(AuthState.authenticated);
      return true;
    } else {
      _error = res['message'] ?? 'Registration failed';
      _setState(AuthState.error);
      return false;
    }
  }

  Future<void> logout() async {
    _setState(AuthState.busy);
    await authRepository.deleteToken();
    _token = null;
    _user = null;
    _setState(AuthState.unauthenticated);
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
