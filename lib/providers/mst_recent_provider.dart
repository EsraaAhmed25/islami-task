import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MstRecentProvider extends ChangeNotifier {
  List<int> mostRecentList = [];

  void getMostRecentList() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> mostRecent = prefs.getStringList("most_recent") ?? [];
    mostRecentList = mostRecent.map((element) => int.parse(element)).toList();
    notifyListeners();
  }
}
