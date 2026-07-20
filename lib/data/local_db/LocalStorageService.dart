import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static const String jwtTokenKey = 'jwtToken';

  static Future<void> clearLocalStorage(String type) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    // await prefs.clear(); //Clear All keys

    // List of keys you want to keep
    Set<String> keysToKeep = {};
    // keysToKeep.add(
    //     firstTimeShowUtilsKey); // Need to keep because we need to show this only one time
    // if (type != AppConstants.deleteAllData) {
    //   keysToKeep.add(olmIdKey);
    //   keysToKeep.add(incidentIdListKey);
    //   keysToKeep.add(rpaBotRefIDsListKey);
    //   keysToKeep.add(useCaseListForFilterKey);
    // }
    // Getting all Keys of SharedPreferences & remove
    Set<String> allKeys = prefs.getKeys();
    for (String key in allKeys) {
      if (!keysToKeep.contains(key)) {
        await prefs.remove(key);
      }
    }
  }

  static Future<void> saveJWTToken(String token) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(jwtTokenKey, token);
  }

  static Future<String?> getJWTToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(jwtTokenKey);
  }
}
