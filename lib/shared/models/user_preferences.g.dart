// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_preferences.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserPreferencesImpl _$$UserPreferencesImplFromJson(
        Map<String, dynamic> json) =>
    _$UserPreferencesImpl(
      darkMode: json['darkMode'] as bool? ?? true,
      pushNotifications: json['pushNotifications'] as bool? ?? true,
      unitSystem:
          $enumDecodeNullable(_$UnitSystemEnumMap, json['unitSystem']) ??
              UnitSystem.metric,
      locale: json['locale'] as String? ?? 'en',
    );

Map<String, dynamic> _$$UserPreferencesImplToJson(
        _$UserPreferencesImpl instance) =>
    <String, dynamic>{
      'darkMode': instance.darkMode,
      'pushNotifications': instance.pushNotifications,
      'unitSystem': _$UnitSystemEnumMap[instance.unitSystem]!,
      'locale': instance.locale,
    };

const _$UnitSystemEnumMap = {
  UnitSystem.metric: 'metric',
  UnitSystem.imperial: 'imperial',
};
