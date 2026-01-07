import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'widgets/hero_section.dart';
import 'widgets/features_section.dart';
import 'widgets/cta_counter.dart';
import 'widgets/cta_section.dart';
import 'widgets/footer.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: isDarkMode ? AppTheme.darkTheme : AppTheme.lightTheme,
      home: HomePage(
        isDarkMode: isDarkMode,
        onThemeChanged: () {
          setState(() {
            isDarkMode = !isDarkMode;
          });
        },
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final bool isDarkMode;
  final VoidCallback onThemeChanged;

  const HomePage({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Landing Widgets'),
        actions: [
          IconButton(
            icon: Icon(
              isDarkMode ? Icons.dark_mode : Icons.light_mode,
            ),
            onPressed: onThemeChanged,
          ),
        ],
      ),
      body: ListView(
        children: const [
          HeroSection(),
          FeaturesSection(),
          SizedBox(height: 24),
          Center(child: CtaCounter()),
          CtaSection(),
          Footer(),
        ],
      ),
    );
  }
}

