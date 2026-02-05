import 'dart:convert';

import 'package:todo_app/practice/Products.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "https://kolzsticks.github.io/Free-Ecommerce-Products-Api/main/products.json";

  static Future<List<dynamic>> fetchProducts() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if(response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);

        return jsonData;
      } else {
        throw Exception("skdj");
      }
    } catch(e) {
      throw Exception("status code $e");
    }
  }
}