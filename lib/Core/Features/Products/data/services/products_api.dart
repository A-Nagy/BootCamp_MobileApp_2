
import 'dart:convert';
import 'package:firstexamples/Core/Features/Products/data/model/product_Dto.dart';
import 'package:http/http.dart' as http;

class ProductsApi {
   static const String _base = 'https://dummyjson.com';

  static Future<List<ProductDto>> fetchAllProducts() async {
    final uri = Uri.parse('$_base/products');


    final response = await http.get(uri, headers: {
      'Accept': 'application/json',

    });

     if (response.statusCode == 200) {
       final Map<String, dynamic> body = jsonDecode(response.body);

       final List<dynamic> productsJson = body['products'] ?? [];

       final List<ProductDto> products = productsJson
          .map((item) => ProductDto.fromJson(item as Map<String, dynamic>))
          .toList();

      return products;
    } else {
       throw Exception('Failed to fetch products, code: ${response.statusCode}');
    }
  }
/*
   static Future<ProductDto> fetchProductById(int id) async {
    final uri = Uri.parse('$_base/products/$id');
    final response = await http.get(uri);
    if (response.statusCode == 200) {
      final Map<String, dynamic> body = jsonDecode(response.body);
       return ProductDto.fromJson(body);
    }
    throw Exception('Failed to fetch product id=$id');
  }*/
}
