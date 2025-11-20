import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  final String baseUrl = "https://votre-api.onrender.com/api";

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
  }

  Future<Map<String, dynamic>> register(Map data) async {
    final url = Uri.parse('$baseUrl/register');
    final res = await http.post(url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(data));
    return jsonDecode(res.body);
  }

  Future<Map<String, dynamic>> login(String email, String password) async {
    final url = Uri.parse('$baseUrl/login');
    final res = await http.post(url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "password": password}));
    final data = jsonDecode(res.body);
    if (data['token'] != null) await saveToken(data['token']);
    return data;
  }

  Future<Map<String, dynamic>> getProfile() async {
    final token = await _getToken();
    final url = Uri.parse('$baseUrl/profile');
    final res = await http.get(url, headers: {"Authorization": "Bearer $token"});
    return jsonDecode(res.body);
  }

  Future<List> getPublications() async {
    final token = await _getToken();
    final url = Uri.parse('$baseUrl/publications');
    final res = await http.get(url, headers: {"Authorization": "Bearer $token"});
    return jsonDecode(res.body);
  }

  Future<void> createPublication(String title, String body) async {
    final token = await _getToken();
    final url = Uri.parse('$baseUrl/publications');
    await http.post(url,
        headers: {
          "Authorization": "Bearer $token",
          "Content-Type": "application/json"
        },
        body: jsonEncode({"title": title, "body": body}));
  }

  Future<void> deletePublication(int id) async {
    final token = await _getToken();
    final url = Uri.parse('$baseUrl/publications/$id');
    await http.delete(url, headers: {"Authorization": "Bearer $token"});
  }
  Future<List<dynamic>> getPosts({String? search}) async {
  String? token = await _getToken();

  final uri = search == null
      ? Uri.parse("$baseUrl/posts")
      : Uri.parse("$baseUrl/posts?search=$search");

  final res = await http.get(
    uri,
    headers: {"Authorization": "Bearer $token"},
  );

  return jsonDecode(res.body);
}

Future<Map<String, dynamic>> addCompany(String name, String cfe, String address) async {
  String? token = await _getToken();

  final res = await http.post(
    Uri.parse("$baseUrl/companies"),
    headers: {
      "Authorization": "Bearer $token",
      "Accept": "application/json"
    },
    body: {
      "name": name,
      "cfe_number": cfe,
      "address": address,
    },
  );

  return jsonDecode(res.body);
}

}
