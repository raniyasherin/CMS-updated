import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  // Use your Mac's local IP
final String baseUrl = Platform.isMacOS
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
    String? token = prefs.getString('token');

    if (token == null || token.isEmpty) {
      print("No token found. User is not logged in.");
      return false;
    }

    final url = Uri.parse('$baseUrl/delete');

    final response = await http.delete(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    print("DELETE URL: $url");
    print("Status code: ${response.statusCode}");
    print("Response body: ${response.body}");

    if (response.statusCode == 200) {
      await prefs.clear();
      return true;
    } else {
      return false;
    }
  } catch (e) {
    print("Error in deleteUser(): $e");
    return false;
  }
}


}
