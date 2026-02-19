import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mon_app_synthese/l10n/app_localizations.dart';

class WelcomePage extends StatelessWidget {
  final String nom;

  const WelcomePage({super.key, required this.nom});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.check_circle_rounded,
                  size: 100,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(height: 32),
                Text(
                  l10n.successMessage(nom),
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                FilledButton(
                  onPressed: () => context.go('/'),
                  child: Text(l10n.backButton),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
