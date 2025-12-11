import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class User {
  final String email;
  final String username;

  User({
    required this.email,
    required this.username,
  });

  User copyWith({String? email, String? username}) {
    return User(
      email: email ?? this.email,
      username: username ?? this.username,
    );
  }
}

class AuthNotifier extends ChangeNotifier {
  User? _user;

  User? get user => _user;
  bool get isLoggedIn => _user != null;

  void login(String email, String password) {
    _user = User(
      email: email,
      username: email.split('@')[0], 
    );
    notifyListeners();
  }

  void updateProfile(String newEmail, String newUsername) {
    if (_user == null) return;
    
    _user = _user!.copyWith(
      email: newEmail,
      username: newUsername,
    );
    notifyListeners();
  }

  void logout() {
    _user = null;
    notifyListeners();
  }
}

final authProvider = ChangeNotifierProvider<AuthNotifier>((ref) {
  return AuthNotifier();
});