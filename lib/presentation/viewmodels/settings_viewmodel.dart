import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tarrot_checker/data/services/ai_service.dart';

/// ViewModel for managing app settings (language, locale, AI provider).
class SettingsViewModel extends ChangeNotifier {
  static const String _localeKey = 'app_locale';
  static const String _aiProviderKey = 'ai_provider';
  final SharedPreferences _prefs;

  Locale _locale;
  Locale get locale => _locale;

  AiProvider _aiProvider;
  AiProvider get aiProvider => _aiProvider;

  SettingsViewModel(this._prefs)
      : _locale = Locale(_prefs.getString(_localeKey) ?? 'vi'),
        _aiProvider = AiProvider.values[_prefs.getInt(_aiProviderKey) ?? 1];
  // Default to Groq (index 1) since it has more free requests

  /// Switch app language.
  Future<void> setLocale(Locale newLocale) async {
    if (_locale == newLocale) return;
    _locale = newLocale;
    await _prefs.setString(_localeKey, newLocale.languageCode);
    notifyListeners();
  }

  /// Toggle between Vietnamese and English.
  Future<void> toggleLanguage() async {
    final newLocale = _locale.languageCode == 'vi'
        ? const Locale('en')
        : const Locale('vi');
    await setLocale(newLocale);
  }

  /// Set AI provider.
  Future<void> setAiProvider(AiProvider provider) async {
    if (_aiProvider == provider) return;
    _aiProvider = provider;
    await _prefs.setInt(_aiProviderKey, provider.index);
    notifyListeners();
  }

  String get languageCode => _locale.languageCode;
  bool get isVietnamese => _locale.languageCode == 'vi';
  bool get isGemini => _aiProvider == AiProvider.gemini;
  bool get isGroq => _aiProvider == AiProvider.groq;
}
