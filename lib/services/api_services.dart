import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:mentorapp/models/problems.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  // ANDROID EMULATOR: Use 'http://10.0.2.2:5000'
  // PHYSICAL DEVICE: Use your PC IP 'http://192.168.x.x:5000'
  // WEB/iOS: Use 'http://127.0.0.1:5000'
  static const String baseUrl = 'http://10.0.2.2:5000/api';

  // --- AUTHENTICATION ---

  static Future<Map<String, dynamic>> login(
    String id,
    String password,
    String role,
  ) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'identifier': id, 'password': password, 'role': role}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      // Save Token Locally
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', data['token']);
      await prefs.setString('role', role);
      return data;
    } else {
      throw Exception(jsonDecode(response.body)['message']);
    }
  }

  static Future<void> registerStudent(Map<String, dynamic> data) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/student/signup'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data),
    );
    if (response.statusCode != 201) {
      throw Exception(jsonDecode(response.body)['message']);
    }
  }

  static Future<void> registerFaculty(Map<String, dynamic> data) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/faculty/signup'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data),
    );
    if (response.statusCode != 201) {
      throw Exception(jsonDecode(response.body)['message']);
    }
  }

  // --- STUDENT ACTIONS ---

  static Future<void> submitProblem(
    String title,
    String desc,
    String subject,
    String category,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    final response = await http.post(
      Uri.parse('$baseUrl/student/submit-problem'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        'title': title,
        'description': desc,
        'subject': subject,
        'category': category,
      }),
    );

    if (response.statusCode != 201) {
      throw Exception('Failed to submit problem');
    }
  }

  static Future<List<Problem>> getMyProblems() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    final response = await http.get(
      Uri.parse('$baseUrl/student/my-problems'),
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body)['problems'];
      return data.map((e) => Problem.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load problems');
    }
  }

  // --- FACULTY ACTIONS ---

  static Future<List<Problem>> getAllProblems() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    final response = await http.get(
      Uri.parse('$baseUrl/faculty/problems'),
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body)['problems'];
      return data.map((e) => Problem.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load problems');
    }
  }

  static Future<void> resolveProblem(int id) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    final response = await http.post(
      Uri.parse('$baseUrl/faculty/resolve/$id'),
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to resolve problem');
    }
  }
}
