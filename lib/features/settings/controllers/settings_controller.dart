import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers.dart';
import '../../../core/security/secure_storage_service.dart';
import '../../../features/auth/controllers/auth_controller.dart';
import '../../../shared/models/user_preferences.dart';

class SettingsController extends StateNotifier<UserPreferences> {
  final Ref _ref;

  SettingsController(this._ref) : super(UserPreferences.defaults) {
    _load();
  }

  Future<void> _load() async {
    final storage = _ref.read(secureStorageServiceProvider);

    final darkModeStr = await storage.read('darkMode');
    final pushStr = await storage.read('pushNotifications');
    final unitStr = await storage.read('unitSystem');
    final localeStr = await storage.read(SecureStorageService.selectedLocale);

    state = UserPreferences(
      darkMode: darkModeStr != 'false',
      pushNotifications: pushStr != 'false',
      unitSystem: unitStr == 'imperial' ? UnitSystem.imperial : UnitSystem.metric,
      locale: localeStr ?? 'en',
    );
  }

  Future<void> _save() async {
    final storage = _ref.read(secureStorageServiceProvider);
    final user = _ref.read(authControllerProvider).valueOrNull;
    final firestore = _ref.read(firestoreServiceProvider);

    await storage.write('darkMode', state.darkMode.toString());
    await storage.write('pushNotifications', state.pushNotifications.toString());
    await storage.write('unitSystem', state.unitSystem.name);
    await storage.write(SecureStorageService.selectedLocale, state.locale);

    if (user != null) {
      await firestore.userDoc(user.id).update({
        'preferences': state.toJson(),
      });
    }
  }

  Future<void> setDarkMode(bool value) async {
    state = state.copyWith(darkMode: value);
    await _save();
  }

  Future<void> setPushNotifications(bool value) async {
    state = state.copyWith(pushNotifications: value);
    await _save();
  }

  Future<void> setUnitSystem(UnitSystem value) async {
    state = state.copyWith(unitSystem: value);
    await _save();
  }

  Future<void> setLocale(String localeCode) async {
    state = state.copyWith(locale: localeCode);
    await _save();
  }
}

final settingsProvider =
    StateNotifierProvider<SettingsController, UserPreferences>((ref) {
  return SettingsController(ref);
});

final themeModeProvider = Provider<ThemeMode>((ref) {
  final prefs = ref.watch(settingsProvider);
  return prefs.darkMode ? ThemeMode.dark : ThemeMode.light;
});
