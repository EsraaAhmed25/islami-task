import 'package:shared_preferences/shared_preferences.dart';

//todo: savedate => write data
void saveLastSuraIndex(int newSuraIndex) async {
  final SharedPreferences sharedPrefs = await SharedPreferences.getInstance();
  //todo: get list from shared pref
  List<String> mostRecentList = sharedPrefs.getStringList("most_recent") ?? [];
  if (mostRecentList.contains("$newSuraIndex")) {
    mostRecentList.remove("$newSuraIndex");
    mostRecentList.insert(0, "$newSuraIndex");
  } else {
    //todo: add suraindex in most_recent
    mostRecentList.insert(0, "$newSuraIndex");
  }
  if (mostRecentList.length > 5) {
    mostRecentList.removeLast();
  }
  //todo : save suraindex
  sharedPrefs.setStringList("most_recent", mostRecentList);
}

// todo: getdata=>read data
Future<List<int>> getMostRecentList() async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  List<String> mostRecent = prefs.getStringList("most_recent") ?? [];
  List<int> mostRecentListAsint = mostRecent
      .map((element) => int.parse(element))
      .toList();
  return mostRecentListAsint;
}
