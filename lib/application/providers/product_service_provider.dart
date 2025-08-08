import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../infrastructure/services/product_service.dart';

final productServiceProvider = Provider<ProductService>((ref) {
  return ProductService();
});
