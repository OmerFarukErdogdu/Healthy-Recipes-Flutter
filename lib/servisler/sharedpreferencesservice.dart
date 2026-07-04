// SharedPreferences servisi - Tema tercihlerini saklamak için
// BIM324 Final - 030123009 Ömer Faruk Erdoğdu

import 'package:shared_preferences/shared_preferences.dart';


class SharedPreferencesService {
  // Tema anahtarı
  static const String temaAnahtari = 'temaMod';

  // Tema tercihini kaydetme (true = karanlık mod)
  static Future<void> Temakaydet(bool karanlikMod) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(temaAnahtari, karanlikMod);
  }

  // Tema tercihini getirme (varsayılan: false = aydınlık mod)
  static Future<bool> Temagetir() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(temaAnahtari) ?? false;
  }
}