import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post_model.dart';
import '../../../data/local/token_storage.dart';
import '../../core/config.dart';

class CommunityService {
  // static const String baseUrl = "http://192.168.31.229:8000/community";

  static Future<List<Post>> getPosts() async {
    final token = await TokenStorage.getToken();
    final response = await http.get(
      Uri.parse('${Config.baseUrl}/community/posts'),
      headers: {
        'Authorization': 'Bearer $token',
      }
      );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => Post.fromJson(e)).toList();
    } else {
      throw Exception('Error al cargar publicaciones');
    }
  }

  static Future<bool> createPost(String content) async {
    final token = await TokenStorage.getToken();

    final response = await http.post(
      Uri.parse('${Config.baseUrl}/community/create'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({'content': content}),
    );

    return response.statusCode == 200 || response.statusCode == 201;
  }

  static Future<bool> commentPost(int postId, String content) async {
    final token = await TokenStorage.getToken();

    final response = await http.post(
      Uri.parse('${Config.baseUrl}/community/posts/$postId/comment'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({'content': content}),
    );

    return response.statusCode == 200;
  }

  static Future<List<Comment>> getComments(int postId) async {
    final response = await http.get(Uri.parse('${Config.baseUrl}/community/comments/$postId'));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => Comment.fromJson(e)).toList();
    } else {
      throw Exception('Error al cargar comentarios');
    }
  }

  static Future<Map<String, dynamic>?> likePost(int postId) async {
    final token = await TokenStorage.getToken();

    try {
      final response = await http.post(
        Uri.parse('${Config.baseUrl}/community/posts/$postId/like'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

}
