import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../application/providers/product_provider.dart';
import '../../domain/models/product.dart';

class CreateProductScreen extends ConsumerWidget {
  const CreateProductScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final createState = ref.watch(productNotifierProvider);
    final createNotifier = ref.read(productNotifierProvider.notifier);

    final nameController = TextEditingController();
    final descriptionController = TextEditingController();
    final priceController = TextEditingController();
    final stockController = TextEditingController();
    final imageController = TextEditingController();
    final categoryController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Crear Producto")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(controller: nameController, decoration: const InputDecoration(labelText: "Nombre")),
            TextField(controller: descriptionController, decoration: const InputDecoration(labelText: "Descripción")),
            TextField(controller: priceController, decoration: const InputDecoration(labelText: "Precio")),
            TextField(controller: stockController, decoration: const InputDecoration(labelText: "Stock")),
            TextField(controller: imageController, decoration: const InputDecoration(labelText: "Imagen")),
            TextField(controller: categoryController, decoration: const InputDecoration(labelText: "Categoría")),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: createState.isLoading
                  ? null
                  : () async {
                      final product = Product(
                        name: nameController.text,
                        description: descriptionController.text,
                        price: double.tryParse(priceController.text) ?? 0.0,
                        stock: int.tryParse(stockController.text) ?? 0,
                        image: imageController.text,
                        category: categoryController.text,
                      );

                      await createNotifier.createProduct(product);

                      if (!context.mounted) return;

                      if (ref.read(productNotifierProvider).hasError) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Error al crear producto")),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Producto creado correctamente")),
                        );
                        Navigator.pop(context);
                      }
                    },
              child: createState.isLoading
                  ? const CircularProgressIndicator()
                  : const Text("Crear"),
            ),
          ],
        ),
      ),
    );
  }
}
