import 'package:dio/dio.dart';
import '../../domain/models/product.dart';

class ProductService {
  final Dio _dio;

  ProductService({Dio? dio})
      : _dio = dio ?? Dio(BaseOptions(baseUrl: 'http://10.0.2.2:3000/api/v1/'));

  Future<List<Product>> fetchProducts() async {
    try {
      final response = await _dio.get('product');
      final data = response.data as List;
      return data.map((json) => Product.fromJson(json)).toList();
    } catch (e) {
      print('Error al obtener productos: $e');
      return [];
    }
  }
Future<void> createProduct(Product product) async {
  final response = await _dio.post('product',
    data: product.toJson(), // Aquí se usa el toJson()
  );

  if (response.statusCode == 201) {
    print('Producto creado exitosamente');
  } else {
    throw Exception('Error al crear el producto');
  }
}
}
