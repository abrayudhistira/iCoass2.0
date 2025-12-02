import 'package:flutter/material.dart';
import 'package:icoass/core/models/users.dart';
import 'package:icoass/core/services/authServices.dart';

class AuthProvider with ChangeNotifier {
  UserModel? _user;
  UserModel? get user => _user;

  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;

  final AuthService _authService = AuthService();

  // --- CHECK STATUS ---
  Future<void> checkLoginStatus() async {
    final token = await _authService.getToken();
    if (token != null) {
      _isLoggedIn = true;
      // Idealnya panggil API get profile di sini untuk mengisi _user
    } else {
      _isLoggedIn = false;
    }
    notifyListeners();
  }

  // --- LOGIN ---
  Future<Map<String, dynamic>> signIn(String username, String password) async {
    final result = await _authService.login(username, password);

    if (result['success'] == true) {
      _isLoggedIn = true;
      _user = UserModel.fromJson(result['user']);
      notifyListeners();
      return {'success': true};
    } else {
      return {'success': false, 'message': result['message']};
    }
  }

  // --- REGISTER ---
  Future<Map<String, dynamic>> signUp({
    required String username,
    required String password,
    required String notelpon,
    required String tanggalLahir,
    required String jeniskelamin,
    required String alamat,
  }) async {
    // Panggil service register
    final result = await _authService.register(
      username: username,
      password: password,
      notelpon: notelpon,
      tanggalLahir: tanggalLahir,
      jeniskelamin: jeniskelamin,
      alamat: alamat,
    );

    // Kita tidak mengubah state _isLoggedIn karena register biasanya butuh login ulang
    return result; 
  }

  // --- LOGOUT ---
  Future<void> signOut() async {
    await _authService.deleteToken();
    _isLoggedIn = false;
    _user = null;
    notifyListeners();
  }
}