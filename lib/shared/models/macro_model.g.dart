// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'macro_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MacroModelImpl _$$MacroModelImplFromJson(Map<String, dynamic> json) =>
    _$MacroModelImpl(
      protein: (json['protein'] as num?)?.toDouble() ?? 0,
      carbs: (json['carbs'] as num?)?.toDouble() ?? 0,
      fat: (json['fat'] as num?)?.toDouble() ?? 0,
    );

Map<String, dynamic> _$$MacroModelImplToJson(_$MacroModelImpl instance) =>
    <String, dynamic>{
      'protein': instance.protein,
      'carbs': instance.carbs,
      'fat': instance.fat,
    };
