
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/user_model.dart';

class ApiService {
  static const String baseUrl = 'http://10.0.2.2:3000';
 

  // GET: Retrieve all students
  Future<List<UserModel>> getUsers() async {
    final response = await http.get(
      Uri.parse('$baseUrl/students'),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);

      return data
          .map((item) => UserModel.fromJson(item))
          .toList();
    }

    throw Exception('Failed to load students: ${response.body}');
  }

  // POST: Register a new student
  Future<void> createUser(UserModel user) async {
    final response = await http.post(
      Uri.parse('$baseUrl/students'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode(user.toJson()),
    );

    if (response.statusCode != 201 &&
        response.statusCode != 200) {
      throw Exception(
        'Failed to register student: ${response.body}',
      );
    }
  }

  // PUT: Update all student information
  Future<void> updateUser(UserModel user) async {
    final response = await http.put(
      Uri.parse('$baseUrl/students/${user.id}'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode(user.toJson()),
    );

    if (response.statusCode != 200) {
      throw Exception(
        'Failed to update student: ${response.body}',
      );
    }
  }

  // PATCH: Update one or more selected fields
  Future<void> patchUser(
    int id,
    Map<String, dynamic> updates,
  ) async {
    final response = await http.patch(
      Uri.parse('$baseUrl/students/$id'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode(updates),
    );

    if (response.statusCode != 200) {
      throw Exception(
        'Failed to update student: ${response.body}',
      );
    }
  }

  // DELETE: Remove a student
  Future<void> deleteUser(int id) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/students/$id'),
    );

    if (response.statusCode != 200) {
      throw Exception(
        'Failed to delete student: ${response.body}',
      );
    }
  }
}
