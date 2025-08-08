import 'package:flutter/material.dart';
import 'package:flutter_application_1/presentation/screens/create_product_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import './presentation/screens/home_screen.dart';
import './presentation/screens/products_screen.dart'; 
void main() {
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mi App de Productos',
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/products': (context) => const ProductsScreen(), 
        '/add-product': (context) => const CreateProductScreen(), // ← nueva ruta
      },
    );
  }
}
