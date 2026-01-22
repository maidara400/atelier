import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../cart/state/cart_provider.dart';

class ProductPage extends StatelessWidget {
  final String id;
  const ProductPage({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Produit $id')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            context.read<CartProvider>().addItem('Produit $id');
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Ajouté au panier')),
            );
          },
          child: const Text('Ajouter au panier'),
        ),
      ),
    );
  }
}
