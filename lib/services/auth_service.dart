import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  final String baseUrl =
      Platform.isMacOS
          ? "http://127.0.0.1:4000/api/auth" // for desktop
          : "http://127.0.0.1:4000/api/auth"; // for mobile/web

  // REGISTER
  Future<bool> register(String name, String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'name': name, 'email': email, 'password': password}),
    );
    return response.statusCode == 201;
  }

  // LOGIN
  Future<bool> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      SharedPreferences prefs = await SharedPreferences.getInstance();

      await prefs.setString('userName', data['user']['name']);
      await prefs.setString('userEmail', email);
      await prefs.setString('token', data['token']);
      await prefs.setInt('userId', data['user']['id']);
      await prefs.setString('userRole', data['user']['role']); // save role

      return true;
    } else {
      print(response.body);
      return false;
    }
  }

  // DELETE USER
  Future<bool> deleteUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      if (token == null) return false;

      final response = await http.delete(
        Uri.parse('$baseUrl/delete'),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      if (response.statusCode == 200) {
        return true;
      } else {
        print("Delete failed: ${response.body}");
        return false;
      }
    } catch (e) {
      print("DeleteUser error: $e");
      return false;
    }
  }

  // get users
  Future<List<dynamic>> getUsers({String search = ""}) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    if (token == null) throw Exception("No auth token found");

    final response = await http.get(
      Uri.parse("$baseUrl?search=$search"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    if (response.statusCode >= 200 && response.statusCode < 300) {
      final data = jsonDecode(response.body);
      if (data is List) return data;
      if (data is Map<String, dynamic> && data.containsKey('auth')) {
        return data['auth'];
      }
      throw Exception("Unexpected response format");
    } else {
      throw Exception(
        "Failed to load customers: ${response.statusCode} -> ${response.body}",
      );
    }
  }

  // update users
  Future<Map<String, dynamic>> updateUser(
    int id,
    Map<String, dynamic> user,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');
    if (token == null) throw Exception("No auth token found");

    final response = await http.put(
      Uri.parse("$baseUrl/$id"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode(user),
    );

    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (response.body.isNotEmpty) {
        final body = jsonDecode(response.body);
        return body['user'] ?? user; // fallback to sending back original data
      } else {
        return user; // backend returned no body, return input as fallback
      }
    } else {
      throw Exception(
        "Failed to update customer: ${response.statusCode} -> ${response.body}",
      );
    }
  }
}
