class Product {
  final String name;
  final String description;
  final double price;
  final int stock;
  final String image;
  final String category;

  Product({
    required this.name,
    required this.description,
    required this.price,
    required this.stock,
    required this.image,
    required this.category,
  });

  // Convertir de JSON a objeto
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: (json['precio'] ?? 0).toDouble(),
      stock: json['stock'] ?? 0,
      image: json['image'] ?? '',
      category: json['category'] ?? '',
    );
  }

  // Convertir de objeto a JSON (para enviar en POST/PUT)
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'precio': price,
      'stock': stock,
      'image': image,
      'category': category,
    };
  }
}
