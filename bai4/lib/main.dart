import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/// ================= APP =================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

/// ================= MODEL =================
class Product {
  final String name;
  final double price;

  const Product({required this.name, required this.price});
}

/// ================= HOME SCREEN =================
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // 🔥 Mock data
  final List<Product> products = const [
    Product(name: 'iPhone 15', price: 999),
    Product(name: 'Samsung S24', price: 899),
    Product(name: 'MacBook Pro', price: 1999),
    Product(name: 'AirPods Pro', price: 249),
  ];

  void _goToDetail(BuildContext context, Product p) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetailScreen(product: p)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Product List')),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final p = products[index];

          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              title: Text(p.name),
              subtitle: Text('\$${p.price}'),
              onTap: () => _goToDetail(context, p),
            ),
          );
        },
      ),
    );
  }
}

/// ================= DETAIL SCREEN =================
class DetailScreen extends StatelessWidget {
  final Product product;

  const DetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Product Detail')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(product.name, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 10),
            Text('\$${product.price}', style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Back'),
            ),
          ],
        ),
      ),
    );
  }
}
