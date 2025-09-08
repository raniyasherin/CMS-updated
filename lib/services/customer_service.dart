import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class CustomerService {
  final String baseUrl =
      Platform.isMacOS
          ? "http://127.0.0.1:4000/api/customers" // for desktop
          : "http://127.0.0.1:4000/api/customers"; // for mobile/web

  // GET all customers
  Future<List<dynamic>> getCustomers({
    String search = "",
    required int page,
  }) async {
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
      if (data is Map<String, dynamic> && data.containsKey('customers')) {
        return data['customers'];
      }
      throw Exception("Unexpected response format");
    } else {
      throw Exception(
        "Failed to load customers: ${response.statusCode} -> ${response.body}",
      );
    }
  }

  // ADD customer
  Future<Map<String, dynamic>> addCustomer(
    Map<String, dynamic> customer,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');
    if (token == null) throw Exception("No auth token found");

    final response = await http.post(
      Uri.parse("$baseUrl/add"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode(customer),
    );

    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (response.body.isNotEmpty) {
        final body = jsonDecode(response.body);
        return body['customer'] ??
            customer; // fallback to sending back original data
      } else {
        return customer; // backend returned no body, return input as fallback
      }
    } else {
      throw Exception(
        "Failed to add customer: ${response.statusCode} -> ${response.body}",
      );
    }
  }

  // UPDATE customer
  Future<Map<String, dynamic>> updateCustomer(
    int id,
    Map<String, dynamic> customer,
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
      body: jsonEncode(customer),
    );

    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (response.body.isNotEmpty) {
        final body = jsonDecode(response.body);
        return body['customer'] ??
            customer; // fallback to sending back original data
      } else {
        return customer; // backend returned no body, return input as fallback
      }
    } else {
      throw Exception(
        "Failed to update customer: ${response.statusCode} -> ${response.body}",
      );
    }
  }

  // DELETE customer
  Future<void> deleteCustomer(int id) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    if (token == null) throw Exception("No auth token found");

    final response = await http.delete(
      Uri.parse("$baseUrl/$id"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception(
        "Failed to delete customer: ${response.statusCode} -> ${response.body}",
      );
    }
  }

  Future<bool> register(String name, String email, String password) async {
    final response = await http.post(
      Uri.parse("$baseUrl/register"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"name": name, "email": email, "password": password}),
    );

    return response.statusCode == 201;
  }

  Future<Map<String, dynamic>?> login(String email, String password) async {
    final response = await http.post(
      Uri.parse("$baseUrl/login"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"email": email, "password": password}),
    );

    if (response.statusCode == 200) {
      return jsonDecode(
        response.body,
      ); // <-- This should be a map containing 'token' and 'user'
    } else {
      print("Login failed: ${response.body}");
      return null;
    }
  }
}
