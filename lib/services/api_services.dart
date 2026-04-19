import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "https://www.themealdb.com/api/json/v1/1";

  Future<dynamic> _get(String endpoint) async {
    final url = Uri.parse("$baseUrl/$endpoint");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Request failed: ${response.statusCode}");
    }
  }

  Future<List<dynamic>> getCategories() async {
    final data = await _get("categories.php");
    return data['categories'];
  }

  Future<List<dynamic>> getMealsByCategory(String category) async {
    final data = await _get("filter.php?c=$category");
    return data['meals'];
  }

  Future<Map<String, dynamic>> getMealDetail(String id) async {
    final data = await _get("lookup.php?i=$id");
    return data['meals'][0];
  }

  Future<List<dynamic>> searchMeal(String query) async {
    final data = await _get("search.php?s=$query");
    return data['meals'] ?? [];
  }

  Future<Map<String, dynamic>> getRandomMeal() async {
    final data = await _get("random.php");
    return data['meals'][0];
  }
}