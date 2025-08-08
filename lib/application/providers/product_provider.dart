import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/product.dart';
import '../../infrastructure/services/product_service.dart';

// Inyección del servicio con Dio
final productServiceProvider = Provider<ProductService>((ref) {
  return ProductService();
});

// Provider para listar productos
final productsProvider = FutureProvider<List<Product>>((ref) async {
  final service = ref.read(productServiceProvider);
  return service.fetchProducts();
});

// StateNotifier para crear productos
class ProductNotifier extends StateNotifier<AsyncValue<void>> {
  final ProductService _service;

  ProductNotifier(this._service) : super(const AsyncValue.data(null));

  Future<void> createProduct(Product product) async {
    state = const AsyncValue.loading();

    try {
      await _service.createProduct(product);
      state = const AsyncValue.data(null);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }
}

// Provider del Notifier
final productNotifierProvider =
    StateNotifierProvider<ProductNotifier, AsyncValue<void>>((ref) {
  final service = ref.read(productServiceProvider);
  return ProductNotifier(service);
});
