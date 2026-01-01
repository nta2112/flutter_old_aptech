// import 'package:http/http.dart' as http;
// import 'product.dart';
// import 'dart:convert';

// class APIHelper {
//   static const String baseUrl = 'https://dummyjson.com';
  
//   Future<List<Product>> getProducts() async {
//     final response = await http.get(Uri.parse('$baseUrl/products'));
//         if (response.statusCode == 200) {
//           List<dynamic> data = json.decode(response.body)['products'];
//           List<Product> products = data.map((json) => Product.fromJson(json)).toList();
//           return products;
//         } else {
//           throw Exception('Failed to load products');
//         }
//   }
// }
// // products

// import 'package:http/http.dart' as http;
// import 'product.dart';
// import 'dart:convert';

// class APIHelper {
//   // static const String baseUrl = 'https://dummyjson.com';
//   static const String baseUrl = 'https://mockapi.io/clone/65efc45fead08fa78a50e7a1';
//   Future<List<Product>> getProducts() async {
//     final response = await http.get(Uri.parse('$baseUrl/test/To-Do'));
//         if (response.statusCode == 200) {
//           List<dynamic> data = json.decode(response.body)['test/To-Do'];
//           List<Product> products = data.map((json) => Product.fromJson(json)).toList();
//           return products;
//         } else {
//           throw Exception('Failed to load products');
//         }
//   }
// }

import 'package:http/http.dart' as http;
import 'product.dart';
import 'dart:convert';

class APIHelper {
  static const String baseUrl = 'https://65efc45fead08fa78a50e7a0.mockapi.io/test/To-Do';
  
  Future<List<Product>> getProducts() async {
    final response = await http.get(Uri.parse('$baseUrl'));
    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      List<Product> products = data.map((json) => Product.fromJson(json)).toList();
      return products;
    } else {
      throw Exception('Failed to load products');
    }
  }
}
