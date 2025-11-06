import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../data/local/token_storage.dart';

class ProfileService {
  static const String baseUrl = "http://10.0.2.2:8000/profile";

  static Future<Map<String, dynamic>?> getProfile() async {
    final token = await TokenStorage.getToken();
    final response = await http.get(
      Uri.parse("$baseUrl/me"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    return null;
  }

  static Future<bool> updateProfile(String username, String email) async {
    final token = await TokenStorage.getToken();
    final response = await http.put(
      Uri.parse("$baseUrl/me"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode({
        "username": username,
        "email": email,
      }),
    );
    return response.statusCode == 200;
  }

  static Future<bool> changePassword(String oldPwd, String newPwd) async {
    final token = await TokenStorage.getToken();
    final response = await http.put(
      Uri.parse("$baseUrl/me/password"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode({
        "old_password": oldPwd,
        "new_password": newPwd,
      }),
    );
    return response.statusCode == 200;
  }
}