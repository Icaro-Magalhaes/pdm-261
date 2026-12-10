import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';
import 'cart_screen.dart';

class CatalogScreen extends StatelessWidget {
  CatalogScreen({super.key});

  final List<Product> products = const [
    Product(
      id: '1',
      name: 'Smartphone',
      price: 1299.90,
      imageUrl: '',
    ),
    Product(
      id: '2',
      name: 'Notebook',
      price: 2899.90,
      imageUrl: '',
    ),
    Product(
      id: '3',
      name: 'Fone de Ouvido',
      price: 149.90,
      imageUrl: '',
    ),
    Product(
      id: '4',
      name: 'Smartwatch',
      price: 299.90,
      imageUrl: '',
    ),
    Product(
      id: '5',
      name: 'Teclado',
      price: 89.90,
      imageUrl: '',
    ),
    Product(
      id: '6',
      name: 'Mouse',
      price: 59.90,
      imageUrl: '',
    ),
  ];

  final List<IconData> productIcons = const [
    Icons.smartphone,
    Icons.laptop,
    Icons.headphones,
    Icons.watch,
    Icons.keyboard,
    Icons.mouse,
  ];

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo de Produtos'),
        backgroundColor: Colors.blue.shade100,
        actions: [
          IconButton(
            icon: Badge(
              label: Text('${cart.itemCount}'),
              child: const Icon(Icons.shopping_cart),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CartScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: Icon(
                productIcons[index],
                size: 40,
                color: Colors.blue,
              ),
              title: Text(
                product.name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                'R\$ ${product.price.toStringAsFixed(2).replaceAll('.', ',')}',
              ),
              trailing: IconButton(
                icon: const Icon(
                  Icons.add_shopping_cart,
                  color: Colors.green,
                ),
                onPressed: () {
                  context.read<CartProvider>().addItem(product);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        '${product.name} adicionado ao carrinho!',
                      ),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}