import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:demo_task/model/product_model.dart';

class ApiService {
  static const String url = 'https://fakestoreapi.com/products';

  static Future<List<ProductModel>> fetchProduct() async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((e) => ProductModel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to Catch Products');
    }
  }
}
