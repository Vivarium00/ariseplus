import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? _user;
  bool _isLoading = true;
  static const _key = 'user_data';

  UserModel? get user => _user;
  bool get isLoggedIn => _user != null;
  bool get isLoading  => _isLoading;

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final data  = prefs.getString(_key);
    if (data != null) _user = UserModel.fromJson(jsonDecode(data));
    _isLoading = false;
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 600));
    final prefs = await SharedPreferences.getInstance();
    final data  = prefs.getString(_key);
    if (data == null) return false;
    final saved = UserModel.fromJson(jsonDecode(data));
    final savedPass = prefs.getString('user_pass') ?? '';
    if (saved.email == email && savedPass == password) {
      _user = saved;
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<bool> register(String name, String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 600));
    final prefs = await SharedPreferences.getInstance();
    _user = UserModel(name:name, email:email, createdAt:DateTime.now());
    await prefs.setString(_key, jsonEncode(_user!.toJson()));
    await prefs.setString('user_pass', password);
    notifyListeners();
    return true;
  }

  Future<void> logout() async {
    _user = null;
    notifyListeners();
  }

  Future<void> updateCalorieGoal(int goal) async {
    if (_user == null) return;
    _user!.calorieGoal = goal;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(_user!.toJson()));
    notifyListeners();
  }
}


