import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:firebase_messaging/firebase_messaging.dart';
import '../../core/config.dart';

class AuthService {
  // static const String baseUrl = "http://192.168.31.229:8000";
  // http://10.0.2.2:8000

  static Future<Map<String, dynamic>> login(String email, String password) async {
    final url = Uri.parse('${Config.baseUrl}/users/login');

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return {'success': true, 'data': data};
    } else {
      return {
        'success': false,
        'error': jsonDecode(response.body)['detail'] ?? 'Error desconocido'
      };
    }
  }

  static Future<Map<String, dynamic>> register(String username, String email, String password) async {
    final url = Uri.parse('${Config.baseUrl}/users/register');

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'username': username,
        'email': email,
        'password': password,
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = jsonDecode(response.body);
      return {'success': true, 'data': data};
    } else {
      final error = jsonDecode(response.body);
      return {
        'success': false,
        'error': error['detail'] ?? 'Error desconocido'
      };

    }
  }

  static Future<Map<String, dynamic>> registerFcmToken(String userId) async {
    try {
      final url = Uri.parse('${Config.baseUrl}/users/$userId/fcm-token');
      final token = await FirebaseMessaging.instance.getToken();

      if (token == null) {
        throw Exception("No se pudo obtener el token FCM");
      }

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({"token": token}),
      );

      if (response.statusCode == 200) {
        return {"success": true, "token": token};
      } else {
        return {"success": false, "ecrror": response.body};
      }
    } catch (e) {
      return {"success": false, "error": e.toString()};
    }
  }
}
