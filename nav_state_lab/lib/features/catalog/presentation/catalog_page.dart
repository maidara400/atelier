import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CatalogPage extends StatelessWidget {
  const CatalogPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Catalogue')),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Produit 1'),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () => context.go('/product/1'),
          ),
        ],
      ),
    );
  }
}
