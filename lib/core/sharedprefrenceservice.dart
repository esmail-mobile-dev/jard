import 'package:shared_preferences/shared_preferences.dart';
import 'package:stockscan/core/injection_conatiiner.dart';
import 'package:stockscan/core/local_lang.dart';

class SharedPrefService {
  SharedPrefService(this._prefs);

  final SharedPreferences _prefs;

  static const String _languageKey = 'lang';

  Future<bool> setLang(String lang) {
    return _prefs.setString(_languageKey, lang);
  }

  String? getLang() {
    return _prefs.getString(_languageKey);
  }

  Future<bool> removeLang() {
    return _prefs.remove(_languageKey);
  }
}

Future<void> initialSharedPrefrenceInjection() async {
  final sharedPreferences = await SharedPreferences.getInstance();

  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);
  sl.registerLazySingleton(() => SharedPrefService(sl()));
  sl.registerFactory(() => LocaleCubit(sl()));
}
