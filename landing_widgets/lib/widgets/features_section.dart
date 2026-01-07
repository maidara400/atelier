import 'package:flutter/material.dart';
import 'feature_card.dart';

class FeaturesSection extends StatelessWidget {
  const FeaturesSection({super.key});

  static const features = [
    {
      'id': 'performance',
      'title': 'High Performance',
      'description': 'Fast rendering and smooth animations.',
    },
    {
      'id': 'ui',
      'title': 'Beautiful UI',
      'description': 'Material 3 & Cupertino widgets.',
    },
    {
      'id': 'productivity',
      'title': 'Developer Productivity',
      'description': 'Hot reload and rich tooling.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: features.map((feature) {
          return FeatureCard(
            key: ValueKey(feature['id']),
            title: feature['title']!,
            description: feature['description']!,
          );
        }).toList(),
      ),
    );
  }
}
