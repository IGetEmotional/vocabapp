import 'package:material_ui/material_ui.dart';
import 'package:vocabapp/constants/colors.dart';
import 'package:vocabapp/lang_words.dart';
import 'package:hive_ce/hive_ce.dart';

import 'package:vocabapp/l10n/app_localizations.dart';

class Words extends StatefulWidget {
  final Language language;
  const Words({super.key, required this.language});

  @override
  State<Words> createState() => _WordsState();
}

class _WordsState extends State<Words> {
  String _userWordEnter = "";
  String _userTranslationEnter = "";
  final box = Hive.box<Language>("LangAndWords");
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context)!.wordsLanguage(widget.language.language),
        ),
        centerTitle: true,
        backgroundColor: AppColors.mainColor,
        titleTextStyle: TextStyle(color: Colors.white, fontSize: 30),
      ),
      body: ListView(children: [showDataTable()]),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showAddWordDialog();
        },
        backgroundColor: AppColors.complimentColorOne.withValues(alpha: 0.8),
        foregroundColor: Colors.white,
        child: Icon(Icons.add),
      ),
    );
  }

  void showAddWordDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            AppLocalizations.of(context)!.addNewTranslation,
            textAlign: TextAlign.center,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: AppLocalizations.of(context)!.word,
                        hintStyle: TextStyle(
                          color: Color.fromRGBO(128, 128, 128, 0.5),
                        ),
                      ),
                      onChanged: (String value) {
                        setState(() {
                          _userWordEnter = value;
                        });
                      },
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: AppLocalizations.of(context)!.translation,
                        hintStyle: TextStyle(
                          color: Color.fromRGBO(128, 128, 128, 0.5),
                        ),
                      ),
                      onChanged: (String value) {
                        setState(() {
                          _userTranslationEnter = value;
                        });
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  if (_userWordEnter.isNotEmpty &&
                      _userTranslationEnter.isNotEmpty) {
                    if (widget.language.words.any(
                      (item) =>
                          item.word.trim().toLowerCase() ==
                              _userWordEnter.toLowerCase() &&
                          item.translation.trim().toLowerCase() ==
                              _userTranslationEnter.toLowerCase(),
                    )) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            AppLocalizations.of(context)!
                                .wordTranslationAlreadyExists,
                          ),
                          duration: Duration(seconds: 3),
                        ),
                      );
                    } else {
                      box
                          .get(widget.language.language)
                          ?.words
                          .add(
                            Word(
                              word: _userWordEnter,
                              translation: _userTranslationEnter,
                            ),
                          );
                      box.get(widget.language.language)?.save();
                      _userWordEnter = "";
                      _userTranslationEnter = "";
                      Navigator.of(context).pop();
                    }
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          AppLocalizations.of(context)!.fieldsCantBeEmpty,
                        ),
                        duration: Duration(seconds: 3),
                      ),
                    );
                  }
                });
              },
              label: Icon(Icons.add),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.complimentColorOne.withValues(
                  alpha: 0.8,
                ),
                foregroundColor: Colors.white,
              ),
            ),
          ],
        );
      },
    );
  }

  void showDeleteDialog(Word word) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            AppLocalizations.of(context)!
                .deleteThisWordQuestion(word.word, word.translation),
          ),
          actions: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    setState(() {
                      final ind = widget.language.words.indexWhere(
                        (item) =>
                            item.word.trim().toLowerCase() ==
                                word.word.trim().toLowerCase() &&
                            item.translation.trim().toLowerCase() ==
                                word.translation.trim().toLowerCase(),
                      );
                      if (ind == -1) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              AppLocalizations.of(context)!.elementNotFound,
                            ),
                            duration: Duration(seconds: 3),
                            backgroundColor: AppColors.complimentColorOne,
                          ),
                        );
                      } else {
                        widget.language.words.removeAt(ind);
                        widget.language.save();
                        Navigator.of(context).pop();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              AppLocalizations.of(context)!.wordDeleted,
                            ),
                            duration: Duration(seconds: 3),
                            backgroundColor: AppColors.complimentColorOne,
                          ),
                        );
                      }
                    });
                  },
                  label: Icon(Icons.check),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.complimentColorOne.withValues(
                      alpha: 0.8,
                    ),
                    foregroundColor: Colors.white,
                  ),
                ),

                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  label: Icon(Icons.close),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget showDataTable() {
    return DataTable(
      columnSpacing: 12,
      horizontalMargin: 16,
      border: TableBorder.all(width: 0.3),
      headingRowColor: WidgetStateColor.resolveWith(
        (states) => AppColors.complimentColorTwo.withValues(alpha: 0.8),
      ),
      columns: <DataColumn>[
        DataColumn(
          label: Text(AppLocalizations.of(context)!.word),
          columnWidth: FlexColumnWidth(1),
        ),
        DataColumn(
          label: Text(AppLocalizations.of(context)!.translation),
          columnWidth: FlexColumnWidth(1),
        ),
        DataColumn(label: Text(""), columnWidth: FixedColumnWidth(48)),
      ],
      rows: <DataRow>[
        for (final word in widget.language.words)
          DataRow(
            cells: <DataCell>[
              DataCell(Text(word.word)),
              DataCell(Text(word.translation)),
              DataCell(
                IconButton(
                  onPressed: () {
                    showDeleteDialog(word);
                  },
                  icon: Icon(Icons.delete),
                ),
              ),
            ],
          ),
      ],
    );
  }
}
