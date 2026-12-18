// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get helloWorld => 'Hello World!';

  @override
  String get languages => 'Languages';

  @override
  String get newLanguage => 'New language';

  @override
  String get languageAlreadyInList => 'Language already in your list';

  @override
  String languageAdded(String lang) {
    return 'Language added ($lang)';
  }

  @override
  String get nameShouldBePresent => 'Language name should be present';

  @override
  String deleteThisLanguageQuestion(String lang) {
    return 'Delete this language? ($lang)';
  }

  @override
  String get languageDeleted => 'Language deleted';

  @override
  String wordsLanguage(String lang) {
    return 'Words ($lang)';
  }

  @override
  String get addNewTranslation => 'Add new translation';

  @override
  String get word => 'Word';

  @override
  String get translation => 'Translation';

  @override
  String get language => 'Language';

  @override
  String get wordTranslationAlreadyExists =>
      'This word-translation already exists';

  @override
  String get fieldsCantBeEmpty => 'Fields can\'t be empty';

  @override
  String deleteThisWordQuestion(String word, String translation) {
    return 'Delete this word? ($word - $translation)';
  }

  @override
  String get elementNotFound => 'Element not found';

  @override
  String get wordDeleted => 'Word deleted';
}
