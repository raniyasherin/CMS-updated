import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ProfileService {
  final String baseUrl = "http://127.0.0.1:4000/api/auth"; // Make consistent

  Future<Map<String, dynamic>?> getProfile() async {
    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    final response = await http.get(
      Uri.parse("$baseUrl/getProfile"),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      print("Error fetching profile: ${response.statusCode} ${response.body}");
      return null;
    }
  }

  Future<bool> updateProfile(String name, String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    Map<String, dynamic> body = {
      "name": name,
      "email": email,
    };
    if (password.isNotEmpty) {
      body["password"] = password;
    }

    final response = await http.put(
      Uri.parse("$baseUrl/updateProfile"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode(body),
    );

    if (response.statusCode != 200) {
      print("Profile update failed: ${response.statusCode}, ${response.body}");
    }

    return response.statusCode == 200;
  }
}
