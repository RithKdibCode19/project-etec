import 'dart:convert';

import 'package:frontend_project/data/models/product.dart';
import 'package:http/http.dart' as http;
class ApiService {
    // https://rithkdibcode19.github.io/api-fake/

    static String baseUrl = "https://rithkdibcode19.github.io/api-fake/";

    static Future<List<Product>> getProducts() async {
        final response = await http.get(Uri.parse(baseUrl));
        if (response.statusCode == 200) {
            final List<dynamic> data = jsonDecode(response.body);
            return data.map((json) => Product.fromJson(json)).toList();
        } else {
            return [];
        }
    }
}