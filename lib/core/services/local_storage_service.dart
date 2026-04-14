import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  final SharedPreferences sharedPreferences;
  const LocalStorageService({required this.sharedPreferences});
  Future<bool> setBool(String key, bool value) async {
    return sharedPreferences.setBool(key, value);
  }

  bool getBool(String key) {
    return sharedPreferences.getBool(key) ?? false;
  }
}
