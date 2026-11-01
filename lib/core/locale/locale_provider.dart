import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// بيتحقن في main() بعد ما التخزين يجهز.
final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError(
    'sharedPreferencesProvider must be overridden in main()',
  ),
);

class LocaleNotifier extends Notifier<Locale> {
  static const _key = 'app_locale';
  static const _supported = {'ar', 'en'};

  @override
  Locale build() {
    final saved = ref.read(sharedPreferencesProvider).getString(_key);
    if (saved != null && _supported.contains(saved)) {
      return Locale(saved);
    }
    return const Locale('ar');
  }

  Future<void> setLocale(Locale locale) async {
    state = locale;
    await ref
        .read(sharedPreferencesProvider)
        .setString(_key, locale.languageCode);
  }
}

final localeProvider =
    NotifierProvider<LocaleNotifier, Locale>(LocaleNotifier.new);