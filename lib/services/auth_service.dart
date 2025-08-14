import 'package:flutter/foundation.dart';

class AuthService extends ChangeNotifier {
  bool _loggedIn = false;
  String _userName = 'Miembro';

  bool get isLoggedIn => _loggedIn;
  String get userName => _userName;

  /// Mock login: cualquier email con '@' y password >= 6 funciona
  Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    if (email.contains('@') && password.length >= 6) {
      _loggedIn = true;
      _userName = email.split('@').first;
      notifyListeners();
      return true;
    }
    return false;
  }

  /// Mock register: siempre "crea" la cuenta
  Future<bool> register(String name, String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    _loggedIn = true;
    _userName = name.isNotEmpty ? name : email.split('@').first;
    notifyListeners();
    return true;
  }

  void logout() {
    _loggedIn = false;
    _userName = 'Miembro';
    notifyListeners();
  }
}
