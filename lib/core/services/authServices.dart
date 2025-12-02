import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter/foundation.dart'; // Diperlukan untuk debugPrint

class AuthService {
  // Ganti dengan IP komputer Anda jika pakai Emulator (misal: 10.0.2.2) atau IP LAN jika di device fisik
  final String _baseUrl = 'http://10.0.2.2:3000'; 
  final _storage = const FlutterSecureStorage();
  final String _tokenKey = 'iniicoass';

  // --- REGISTER ---
  Future<Map<String, dynamic>> register({
    required String username,
    required String password,
    required String notelpon,
    required String tanggalLahir, // Format YYYY-MM-DD
    required String jeniskelamin, // 'L' atau 'P'
    required String alamat,
  }) async {
    final registerUrl = Uri.parse('$_baseUrl/register');
    final requestBody = {
      'username': username,
      'password': password,
      'notelpon': notelpon,
      'tanggal_lahir': tanggalLahir,
      'jeniskelamin': jeniskelamin,
      'alamat': alamat,
    };

    // --- LOGGING DEBUGS START: Tampilkan apa yang akan dikirim ---
    debugPrint('--- [REGISTER DEBUG] ---');
    debugPrint('URL API: $registerUrl');
    debugPrint('Payload yang dikirim: ${jsonEncode(requestBody)}');
    // --- LOGGING DEBUGS END ---

    try {
      final response = await http.post(
        registerUrl,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(requestBody),
      );

      final responseBody = jsonDecode(response.body);
      
      // --- LOGGING DEBUGS START: Tampilkan respons dari server ---
      debugPrint('Status Code Diterima: ${response.statusCode}');
      debugPrint('Response Body Diterima: ${response.body}');
      debugPrint('------------------------');
      // --- LOGGING DEBUGS END ---

      if (response.statusCode == 201) {
        return {
          'success': true, 
          'message': responseBody['message'] ?? 'Registrasi berhasil'
        };
      } else {
        // Jika status bukan 201, gunakan pesan dari backend
        return {
          'success': false, 
          'message': responseBody['message'] ?? 'Registrasi gagal (Status ${response.statusCode})'
        };
      }
    } catch (e) {
      debugPrint('Error Koneksi/Register: $e');
      return {'success': false, 'message': 'Gagal terhubung ke server: $e'};
    }
  }

  // --- LOGIN ---
   Future<Map<String, dynamic>> login(String username, String password) async {
    final loginUrl = Uri.parse('$_baseUrl/login');
    final requestBody = {'username': username, 'password': password};

    // --- LOGGING DEBUGS START: Tampilkan apa yang akan dikirim ---
    debugPrint('--- [LOGIN DEBUG] ---');
    debugPrint('URL API: $loginUrl');
    debugPrint('Payload yang dikirim: ${jsonEncode(requestBody)}');
    // --- LOGGING DEBUGS END ---
    
    try {
      final response = await http.post(
        loginUrl,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(requestBody),
      );

      final responseBody = jsonDecode(response.body);

      // --- LOGGING DEBUGS START: Tampilkan respons dari server ---
      debugPrint('Status Code Diterima: ${response.statusCode}');
      debugPrint('Response Body Diterima: ${response.body}');
      debugPrint('------------------------');
      // --- LOGGING DEBUGS END ---

      if (response.statusCode == 200) {
        final token = responseBody['token'];
        if (token != null) {
          await saveToken(token);
        }
        
        // Pastikan 'user' key ada dan tidak null
        if (responseBody['user'] == null) {
             return {'success': false, 'message': 'Login Sukses, tapi data pengguna (key "user") tidak ditemukan di respons server.'};
        }

        return {'success': true, 'user': responseBody['user']};
      } else {
        return {'success': false, 'message': responseBody['message'] ?? 'Login gagal'};
      }
    } catch (e) {
      debugPrint('Error Koneksi/Login: $e');
      return {'success': false, 'message': 'Connection error: $e'};
    }
  }

  // --- TOKEN MANAGEMENT ---
  Future<void> saveToken(String token) async => await _storage.write(key: _tokenKey, value: token);
  Future<String?> getToken() async => await _storage.read(key: _tokenKey);
  Future<void> deleteToken() async => await _storage.delete(key: _tokenKey);
}