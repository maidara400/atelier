import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const delegate = _AppLocalizationsDelegate();

  bool get _isFr => locale.languageCode == 'fr';

  String get appTitle => _isFr ? 'Mon App' : 'My App';
  String get homeWelcome => _isFr ? 'Bienvenue !' : 'Welcome!';
  String get homeSubtitle => _isFr
      ? 'Créez votre compte pour commencer.'
      : 'Create your account to get started.';
  String get homeButton => _isFr ? "S'inscrire" : 'Sign up';
  String get signupTitle => _isFr ? 'Inscription' : 'Sign Up';
  String get fieldNom => _isFr ? 'Nom' : 'Last name';
  String get fieldPrenom => _isFr ? 'Prénom' : 'First name';
  String get fieldEmail => _isFr ? 'Adresse e-mail' : 'Email address';
  String get fieldPassword => _isFr ? 'Mot de passe' : 'Password';
  String get fieldConfirmPassword =>
      _isFr ? 'Confirmer le mot de passe' : 'Confirm password';
  String get fieldCgu =>
      _isFr ? "J'accepte les conditions d'utilisation" : 'I accept the terms of use';
  String get buttonSubmit => _isFr ? 'Créer mon compte' : 'Create my account';
  String get errorRequired => _isFr ? 'Ce champ est obligatoire' : 'This field is required';
  String get errorEmail =>
      _isFr ? 'Adresse e-mail invalide' : 'Invalid email address';
  String get errorPasswordLength => _isFr
      ? 'Le mot de passe doit contenir au moins 6 caractères'
      : 'Password must be at least 6 characters';
  String get errorPasswordMatch => _isFr
      ? 'Les mots de passe ne correspondent pas'
      : 'Passwords do not match';
  String get errorCgu =>
      _isFr ? 'Vous devez accepter les CGU' : 'You must accept the terms';
  String successMessage(String nom) =>
      _isFr ? 'Inscription réussie ! Bienvenue $nom.' : 'Registration successful! Welcome $nom.';
  String get dialogOk => 'OK';
  String get backButton => _isFr ? 'Retour' : 'Back';
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      ['fr', 'en'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
