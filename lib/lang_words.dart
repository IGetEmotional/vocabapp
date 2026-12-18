import 'package:hive_ce/hive_ce.dart';

part 'lang_words.g.dart';

@HiveType(typeId: 0)
class Language extends HiveObject {
  @HiveField(0)
  String language;
  @HiveField(1)
  List<Word> words;

  Language({required this.language, List<Word>? words}) : words = words ?? [];
}

@HiveType(typeId: 1)
class Word {
  @HiveField(0)
  String word;
  @HiveField(1)
  String translation;

  Word({required this.word, required this.translation});
}
