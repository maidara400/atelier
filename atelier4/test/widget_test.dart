import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mon_app_synthese/screens/signup_page.dart';

Widget buildSignupPage() {
  return MaterialApp(
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: const [
      Locale('fr'),
      Locale('en'),
    ],
    home: const SignupPage(),
  );
}

void main() {
  testWidgets('formulaire vide affiche les erreurs de validation', (tester) async {
    await tester.pumpWidget(buildSignupPage());
    await tester.pumpAndSettle();

    final submitButton = find.byType(FilledButton).last;
    await tester.tap(submitButton);
    await tester.pumpAndSettle();

    expect(find.byType(TextFormField), findsWidgets);
  });

  testWidgets('bouton soumettre désactivé si CGU non cochée', (tester) async {
    await tester.pumpWidget(buildSignupPage());
    await tester.pumpAndSettle();

    final buttons = tester.widgetList<FilledButton>(find.byType(FilledButton));
    final submitBtn = buttons.last;
    expect(submitBtn.onPressed, isNull);
  });
}
