import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ProductService {
  ProductService._();
  static final ProductService instance = ProductService._();

  static const _baseUrl = 'https://fakestoreapi.com';

  Future<List<Product>> fetchProducts() async {
    final uri = Uri.parse('$_baseUrl/products');
    final response = await http.get(uri);
    if (response.statusCode != 200) {
      throw Exception('Impossible de charger les produits');
    }
    final raw = jsonDecode(response.body) as List<dynamic>;
    return raw
        .map((productJson) => Product.fromJson(productJson as Map<String, dynamic>))
        .toList();
  }
}
