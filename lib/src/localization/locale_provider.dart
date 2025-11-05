import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/di/injection.dart';

final localeProvider = StateNotifierProvider<LocaleNotifier, Locale>((ref) {
  return LocaleNotifier(getIt<SharedPreferences>());
});

class LocaleNotifier extends StateNotifier<Locale> {
  final SharedPreferences _prefs;
  static const String _localeKey = 'app_locale';

  LocaleNotifier(this._prefs) : super(const Locale('en', 'US')) {
    _loadLocale();
  }

  void _loadLocale() {
    final localeCode = _prefs.getString(_localeKey);
    if (localeCode != null) {
      final parts = localeCode.split('_');
      if (parts.length == 2) {
        state = Locale(parts[0], parts[1]);
      }
    }
  }

  Future<void> setLocale(Locale locale) async {
    await _prefs.setString(_localeKey, '${locale.languageCode}_${locale.countryCode}');
    state = locale;
  }

  Future<void> setEnglish() async {
    await setLocale(const Locale('en', 'US'));
  }

  Future<void> setVietnamese() async {
    await setLocale(const Locale('vi', 'VN'));
  }
}
