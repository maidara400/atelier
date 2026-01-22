import 'package:flutter/material.dart';

enum AuthStatus { unknown, authenticated, unauthenticated }

class AuthProvider extends ChangeNotifier {
  AuthStatus status = AuthStatus.unauthenticated;

  bool get isAuthenticated => status == AuthStatus.authenticated;

  void login() {
    status = AuthStatus.authenticated;
    notifyListeners();
  }

  void logout() {
    status = AuthStatus.unauthenticated;
    notifyListeners();
  }
}
