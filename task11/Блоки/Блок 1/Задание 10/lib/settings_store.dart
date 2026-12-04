import 'package:shared_preferences/shared_preferences.dart';

class SettingsStore {
  Future<String?> readTheme() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('theme');
  }
  Future<void> writeTheme(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('theme', value);
  }
  Future<void> clearTheme() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('theme');
  }
}
