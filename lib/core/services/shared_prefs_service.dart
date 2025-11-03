import 'package:app_smartedu_3220/common/enums/shared_prefs_key.dart';
import 'package:app_smartedu_3220/common/extensions/shared_prefs_key_extension.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsService {
  final SharedPreferences _prefs;

  SharedPrefsService({required SharedPreferences prefs}) : _prefs = prefs;

  // Save value
  Future<void> saveString(SharedPrefsKey key, String value) async {
    await _prefs.setString(key.getVal, value);
  }

  // Get value
  String? getString(SharedPrefsKey key) {
    return _prefs.getString(key.getVal);
  }

  // Clear
  void clearLocalData() => _prefs.clear();
}
