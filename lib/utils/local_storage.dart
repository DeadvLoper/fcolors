import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static LocalStorage get instance => _get();
  const LocalStorage();

  static LocalStorage _get() {
    return LocalStorage();
  }

  Future<SharedPreferences> getInstance() async {
    return await SharedPreferences.getInstance();
  }

  Future<bool> setBool(bool value, String key) async {
    final SharedPreferences instance = await getInstance();
    return instance.setBool(key, value);
  }

  Future<bool?> getBool(String key) async {
    final SharedPreferences instance = await getInstance();
    return instance.getBool(key);
  }
}
