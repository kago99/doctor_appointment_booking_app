import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/user.dart';

class AuthProvider extends ChangeNotifier {
  String? _username;

  String? get username => _username;
  bool get isLoggedIn => _username != null;

  Future<bool> login(String username, String password) async {
    final usersBox = Hive.box<User>('users');
    final user = usersBox.values.firstWhere(
      (u) => u.username == username && u.password == password,
      orElse: () => User('', ''),
    );

    if (user.username.isNotEmpty) {
      _username = username;
      notifyListeners();
      return true;
    }
    return false;
  }

  void logout() {
    _username = null;
    notifyListeners();
  }
}