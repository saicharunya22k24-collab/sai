import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/app_localizations.dart';

/// Holds and persists the currently selected app language.
class LocaleController extends ChangeNotifier {
  LocaleController({String initialLanguageCode = AppLocalizations.defaultLanguageCode})
      : _languageCode = AppLocalizations.normalizeCode(initialLanguageCode);

  /// Preference key used to persist the user's selected language code.
  static const String storageKey = 'app_locale_code';

  String _languageCode;

  String get languageCode => _languageCode;

  Locale get locale => Locale(_languageCode);

  AppLanguage get currentLanguage => AppLocalizations.languageForCode(_languageCode);

  /// Updates the active locale immediately and persists it to local storage.
  Future<void> setLanguageCode(String code) async {
    final normalized = AppLocalizations.normalizeCode(code);
    if (normalized == _languageCode) return;

    _languageCode = normalized;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(storageKey, normalized);
    } catch (_) {
      // Non-fatal if local storage is unavailable.
    }
  }
}

/// Exposes [LocaleController] to descendant widgets.
class LocaleScope extends InheritedNotifier<LocaleController> {
  const LocaleScope({
    super.key,
    required LocaleController controller,
    required super.child,
  }) : super(notifier: controller);

  static LocaleController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<LocaleScope>();
    assert(scope != null, 'No LocaleScope found in widget tree.');
    return scope!.notifier!;
  }

  static LocaleController? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<LocaleScope>()?.notifier;
  }
}
