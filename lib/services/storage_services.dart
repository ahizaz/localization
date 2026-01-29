import 'package:shared_preferences/shared_preferences.dart';

class StrogaeService{
  static Future<void>saveLanguage(String code)async{
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language_code', code);
  }
  static Future <String?>getLanguage()async{
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('language_code');
  }
  static Future<void>saveTheme(bool isDark)async{
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_dark', isDark);
  }
  static Future<bool?>getTheme()async{
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('is_dark');
  }
}