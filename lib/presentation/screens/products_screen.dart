import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/product.dart';
import '../../application/providers/product_provider.dart';

class ProductsScreen extends ConsumerWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productosAsync = ref.watch(productsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Productos del Día')),

      body: productosAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Error: $error')),
        data: (productos) {
          if (productos.isEmpty) {
            return const Center(child: Text('No hay productos disponibles.'));
          }

          return ListView.separated(
            itemCount: productos.length,
            separatorBuilder: (_, __) => const Divider(height: 30),
            itemBuilder: (_, index) {
              final p = productos[index];

              return Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Nombre: ${p.name}',
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text('Descripción: ${p.description}'),
                    Text('Precio: \$${p.price.toStringAsFixed(2)}'),
                    Text('Stock: ${p.stock}'),
                    Text('Categoría: ${p.category}'),
                    if (p.image.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Image.network(
                          p.image,
                          height: 120,
                          errorBuilder: (context, error, stackTrace) =>
                              const Text('No se pudo cargar la imagen'),
                        ),
                      ),
                  ],
                ),
              );
            },
          );
        },
      ),

     floatingActionButton: FloatingActionButton(
      onPressed: () {
       Navigator.pushNamed(context, '/add-product');
  },
  child: const Icon(Icons.add),
    ),
  );    
  }
}
