import 'package:material_ui/material_ui.dart';
import 'package:vocabapp/l10n/app_localizations.dart';

import 'package:vocabapp/lang_words.dart';
import 'package:vocabapp/pages/words_page.dart';

import 'package:hive_ce/hive_ce.dart';
import 'package:vocabapp/constants/colors.dart';

class Languages extends StatefulWidget {
  const Languages({super.key});
  @override
  State<Languages> createState() => _LanguagesState();
}

class _LanguagesState extends State<Languages> {
  final box = Hive.box<Language>("LangAndWords");
  String _userLangEnter = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.mainColor,
        titleTextStyle: TextStyle(color: Colors.white, fontSize: 30),
        title: Text(AppLocalizations.of(context)!.languages),
        centerTitle: true,
      ),
      body: SafeArea(
        child: ListView.builder(
          itemCount: box.length,
          itemBuilder: (BuildContext context, int index) {
            return GestureDetector(
              onTap: () => {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => Words(language: box.getAt(index)!),
                  ),
                ),
              },
              child: Card(
                child: ListTile(
                  tileColor: AppColors.complimentColorTwo.withValues(
                    alpha: 0.7,
                  ),
                  title: Text(
                    box.getAt(index)!.language,
                    style: TextStyle(fontSize: 30),
                  ),
                  trailing: IconButton(
                    onPressed: () {
                      setState(() {
                        showDeleteDialog(index);
                      });
                    },
                    icon: Icon(Icons.delete),
                  ),
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showNewLanguageDialog();
        },
        backgroundColor: AppColors.complimentColorOne.withValues(alpha: 0.8),
        foregroundColor: Colors.white,
        child: Icon(Icons.add),
      ),
    );
  }

  void showNewLanguageDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(AppLocalizations.of(context)!.newLanguage),
          content: TextField(
            decoration: InputDecoration(
              hintText: AppLocalizations.of(context)!.language,
              hintStyle: TextStyle(color: Color.fromRGBO(128, 128, 128, 0.5)),
            ),
            onChanged: (String value) {
              setState(() {
                _userLangEnter = value;
              });
            },
          ),
          actions: [
            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  if (_userLangEnter.isNotEmpty) {
                    if ((box.containsKey(_userLangEnter))) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            AppLocalizations.of(context)!.languageAlreadyInList,
                          ),
                          duration: Duration(seconds: 3),
                        ),
                      );
                    } else {
                      box.put(
                        _userLangEnter,
                        Language(language: _userLangEnter),
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            AppLocalizations.of(context)!
                                .languageAdded(_userLangEnter),
                          ),
                          duration: Duration(seconds: 3),
                          backgroundColor: AppColors.complimentColorOne,
                        ),
                      );
                      _userLangEnter = "";
                      Navigator.of(context).pop();
                    }
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          AppLocalizations.of(context)!.nameShouldBePresent,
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

  void showDeleteDialog(int index) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            AppLocalizations.of(context)!
                .deleteThisLanguageQuestion(box.getAt(index)!.language),
          ),
          actions: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    setState(() {
                      box.deleteAt(index);
                      Navigator.of(context).pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            AppLocalizations.of(context)!.languageDeleted,
                          ),
                          duration: Duration(seconds: 3),
                          backgroundColor: AppColors.complimentColorOne,
                        ),
                      );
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
}
