import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_application_1/variables.dart';
import 'package:flutter_application_1/program.dart';

class ApiService {
  

  static Future<List<Program>> getPrograms() async {
    final response = await http.get(Uri.parse('$baseUrl/programs'));

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((e) => Program.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load programs');
    }
  }
}
