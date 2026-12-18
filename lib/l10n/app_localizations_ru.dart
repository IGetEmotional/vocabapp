// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get helloWorld => 'Привет, мир!';

  @override
  String get languages => 'Языки';

  @override
  String get newLanguage => 'Новый язык';

  @override
  String get languageAlreadyInList => 'Язык уже в Вашем списке';

  @override
  String languageAdded(String lang) {
    return 'Язык добавлен ($lang)';
  }

  @override
  String get nameShouldBePresent => 'Требуется название языка';

  @override
  String deleteThisLanguageQuestion(String lang) {
    return 'Удалить этот язык? ($lang)';
  }

  @override
  String get languageDeleted => 'Язык удалён';

  @override
  String wordsLanguage(String lang) {
    return 'Слова ($lang)';
  }

  @override
  String get addNewTranslation => 'Добавить перевод';

  @override
  String get word => 'Слово';

  @override
  String get translation => 'Перевод';

  @override
  String get language => 'Язык';

  @override
  String get wordTranslationAlreadyExists => 'Этот перевод уже существует';

  @override
  String get fieldsCantBeEmpty => 'Поля не должны быть пустыми';

  @override
  String deleteThisWordQuestion(String word, String translation) {
    return 'Удалить это слово? ($word - $translation)';
  }

  @override
  String get elementNotFound => 'Элемент не найден';

  @override
  String get wordDeleted => 'Слово удалено';
}
