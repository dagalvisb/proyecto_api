
import 'package:flutter_api/model/user.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;



class ApiService {
  final String baseUrl = "https://jsonplaceholder.typicode.com";
  Future<List<User>> fetchUsers() async {
    final url = Uri.parse("$baseUrl/users");
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final List<dynamic> jsonData = jsonDecode(response.body);
      return jsonData.map((item) => User.fromJson(item)).toList();
    } else {
      throw Exception("Error al cargar usuarios");
    }
  }
}
