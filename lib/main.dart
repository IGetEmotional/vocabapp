import 'package:hive_ce_flutter/adapters.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vocabapp/hive_registrar.g.dart';
import 'package:vocabapp/lang_words.dart';

import 'pages/languages_page.dart';
import 'l10n/app_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapters();
  await Hive.openBox<Language>("LangAndWords");
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      actions: {},
      initialRoute: '/',
      routes: {'/': (context) => Languages()},
      supportedLocales: AppLocalizations.supportedLocales,
    ),
  );
}
