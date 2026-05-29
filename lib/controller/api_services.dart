import 'package:flutter_machine_test/controller/api_client.dart';
import 'package:flutter_machine_test/model/product.dart';

class ApiServices {
  final Apiclient apiClient;

  ApiServices([Apiclient? apiClient]) : apiClient = apiClient ?? Apiclient();

  Future<List<Product>> fetchProducts() async {
    try {
      final response = await apiClient.get(endpoint: '/products');
      final data = response.data;
      if (data is List) {
        return data
            .map((e) => Product.fromJson(Map<String, dynamic>.from(e)))
            .toList();
      } else if (data is Map) {
        return [Product.fromJson(Map<String, dynamic>.from(data))];
      }
      throw Exception('Failed to fetch products: Invalid response format');
    } catch (e) {
      throw Exception('Failed to fetch products: $e');
    }
  }
}
