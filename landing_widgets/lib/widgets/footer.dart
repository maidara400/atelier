import 'package:flutter/material.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      color: colorScheme.surface,
      child: Column(
        children: [
          Text(
            '© 2026 Landing Widgets',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.facebook),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.linked_camera), // placeholder
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.code),
                onPressed: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }
}
