import 'package:flutter/material.dart';

import '../services/auth_service.dart';

class AppAuthProvider extends ChangeNotifier {

  final AuthService _authService =
      AuthService();

  bool _isLoading = false;

  bool get isLoading =>
      _isLoading;

  Future<void> login({
    required String email,
    required String password,
  }) async {

    try {

      _isLoading = true;
      notifyListeners();

      await _authService.login(
        email: email,
        password: password,
      );

    } finally {

      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> register({
    required String email,
    required String password,
  }) async {

    try {

      _isLoading = true;
      notifyListeners();

      await _authService.register(
        email: email,
        password: password,
      );

    } finally {

      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {

    await _authService.logout();

    notifyListeners();
  }
}