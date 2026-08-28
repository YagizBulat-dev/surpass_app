import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_preferences.freezed.dart';
part 'user_preferences.g.dart';

enum UnitSystem { metric, imperial }

@freezed
class UserPreferences with _$UserPreferences {
  const factory UserPreferences({
    @Default(true) bool darkMode,
    @Default(true) bool pushNotifications,
    @Default(UnitSystem.metric) UnitSystem unitSystem,
    @Default('en') String locale,
  }) = _UserPreferences;

  factory UserPreferences.fromJson(Map<String, dynamic> json) =>
      _$UserPreferencesFromJson(json);

  static const defaults = UserPreferences();
}
