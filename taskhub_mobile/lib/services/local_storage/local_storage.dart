import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  Future<void> saveString(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }

  Future<String?> getString(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(key);
  }

  Future<void> removeString(String key) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(key);
  }

  Future<void> updateString(String key, String newValue) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, newValue);
  }

  Future<String?> getURLapi() async {
    return await LocalStorage().getString('BASE_URL');
  }

  Future<String?> getURLtoken() async {
    return await LocalStorage().getString('token');
  }
}
