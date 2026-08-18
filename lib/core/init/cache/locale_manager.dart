import 'package:get/get.dart';
import 'package:matchup/core/extension/preference_extension.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleManager {
  LocaleManager._init() {
    SharedPreferences.getInstance().then((value) {
      _preferences = value;
    });
  }
  static final LocaleManager _instance = LocaleManager._init();
  SharedPreferences? _preferences;
  RxInt programPremium = 0.obs;


  static LocaleManager get instance => _instance;


  static Future prefrencesInit() async {
    instance._preferences ??= await SharedPreferences.getInstance();
  }

  Future<void> clearAll() async {
    await _preferences!.clear();
  }

  Future<void> clearAllSaveFirst() async {
    if (_preferences != null) {
      await _preferences!.clear();
    }
  }

  Future<void> remove(String key) async {
    await _preferences!.remove(key);
  }

  Future<void> setStringValue(String key, String value) async {
    await _preferences!.setString(key.toString(), value);
  }
  Future<void> setStringListValue(String key, List<String> value) async {
    await _preferences!.setStringList(key.toString(), value);
  }

  Future<void> setBoolValue(String key, bool value) async {
    await _preferences!.setBool(key.toString(), value);
  }

  Future<void> setIntValue(String key, int value) async {
    await _preferences!.setInt(key.toString(), value);
  }

  String? getStringValue(String key)  => _preferences?.getString(key.toString());

  List<String>? getStringListValue(String key)  => _preferences?.getStringList(key.toString()) ;

  bool? getBoolValue(String key) => _preferences!.getBool(key.toString());

  int? getIntValue(String key) => _preferences!.getInt(key.toString());


}
