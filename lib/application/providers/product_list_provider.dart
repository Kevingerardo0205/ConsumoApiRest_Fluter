import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/product.dart';
import 'product_service_provider.dart';

final productListProvider = FutureProvider<List<Product>>((ref) async {
  final service = ref.watch(productServiceProvider);
  return service.fetchProducts();
});
