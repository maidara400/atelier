import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final bool isWide = constraints.maxWidth >= 600;

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: isWide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: const [
                        Expanded(child: _HeroText()),
                        SizedBox(width: 32),
                        Expanded(child: _HeroImage()),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        _HeroImage(),
                        SizedBox(height: 24),
                        _HeroText(),
                      ],
                    ),
            ),
          );
        },
      ),
    );
  }
}

class _HeroText extends StatelessWidget {
  const _HeroText();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Build Faster with Flutter',
          style: Theme.of(context)
              .textTheme
              .headlineLarge
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Text(
          'Create beautiful, fast and responsive cross-platform applications '
          'for mobile, web and desktop with a single codebase.',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 24),
        ElevatedButton(
          onPressed: () {
            // CTA action
          },
          child: const Text('Get Started'),
        ),
      ],
    );
  }
}

// Version mise à jour avec WebP + FadeInImage + precacheImage
class _HeroImage extends StatefulWidget {
  const _HeroImage();

  @override
  State<_HeroImage> createState() => _HeroImageState();
}

class _HeroImageState extends State<_HeroImage> {
  @override
  void initState() {
    super.initState();
    // Précharge l'image Hero
    precacheImage(
      const AssetImage('assets/images/hero.webp'),
      context,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.2,
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(
          child: FadeInImage(
            placeholder: const AssetImage('assets/images/placeholder.webp'),
            image: const AssetImage('assets/images/hero.webp'),
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
