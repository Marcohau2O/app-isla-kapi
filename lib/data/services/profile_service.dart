import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../core/config.dart';
import '../local/token_storage.dart';
import '../../presentation/widgets/alert.dart';

class ProfileService {
  static Future<Map<String, dynamic>?> getProfile(BuildContext context) async {
    final token = await TokenStorage.getToken();

    if (token == null) {
      showAppAlert(context, "No hay sesión activa");
      return null;
    }

    final url = Uri.parse('${Config.baseUrl}/profile/me');

    final response = await http.get(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      showAppAlert(context, "Perfil cargado correctamente", color: Colors.green);
      return jsonDecode(response.body);
    } else {
      showAppAlert(context, "Error al cargar perfil (${response.statusCode})");
      return null;
    }
  }

  static Future<bool> updateProfile(
      BuildContext context, String username, String email) async {
    final token = await TokenStorage.getToken();

    if (token == null) {
      showAppAlert(context, "No hay sesión activa");
      return false;
    }

    final url = Uri.parse('${Config.baseUrl}/profile/me');

    final response = await http.put(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        "username": username,
        "email": email,
      }),
    );

    if (response.statusCode == 200) {
      showAppAlert(context, "Perfil actualizado correctamente", color: Colors.green);
      return true;
    } else {
      showAppAlert(context, "Error al actualizar perfil");
      return false;
    }
  }

  static Future<bool> changePassword(
    BuildContext context,
    String oldPassword,
    String newPassword,
  ) async {
    final token = await TokenStorage.getToken();

    if (token == null) {
      showAppAlert(context, "No hay sesión activa");
      return false;
    }

    final url = Uri.parse('${Config.baseUrl}/profile/me/password');

    final response = await http.put(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        "old_password": oldPassword,
        "new_password": newPassword,
      }),
    );

    if (response.statusCode == 200) {
      showAppAlert(context, "Contraseña cambiada correctamente", color: Colors.green);
      return true;
    } else if (response.statusCode == 400) {
      showAppAlert(context, "La contraseña actual es incorrecta");
    } else {
      showAppAlert(context, "Error al cambiar contraseña");
    }

    return false;
  }
}
