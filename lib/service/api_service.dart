import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:product_catalog/model/product_model.dart';


class ApiService {
  Future<List<Product>> fetchProducts() async {
    final url = Uri.parse("https://fakestoreapi.com/products");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(response.body);
      return jsonList.map((json) => Product.fromJson(json)).toList();
    } else {
      throw Exception("Failed to load products");
    }
  }
}
