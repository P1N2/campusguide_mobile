import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/university.dart';

class ApiService {
  static const String baseUrl = "http://192.168.12.34:5000";

  static Future<List<University>> getUniversities() async {
    final response = await http.get(Uri.parse('$baseUrl/universites'));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List universitiesJson = data['data'];
      return universitiesJson.map((json) => University.fromJson(json)).toList();
    } else {
      throw Exception("Erreur lors de la récupération des universités");
    }
  }
}
