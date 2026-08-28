// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MealModelImpl _$$MealModelImplFromJson(Map<String, dynamic> json) =>
    _$MealModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      type: $enumDecode(_$MealTypeEnumMap, json['type']),
      macros: MacroModel.fromJson(json['macros'] as Map<String, dynamic>),
      calories: (json['calories'] as num).toInt(),
      imageUrl: json['imageUrl'] as String?,
      ingredients: (json['ingredients'] as List<dynamic>?)
              ?.map((e) => IngredientModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      loggedAt: DateTime.parse(json['loggedAt'] as String),
      isLogged: json['isLogged'] as bool? ?? true,
    );

Map<String, dynamic> _$$MealModelImplToJson(_$MealModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': _$MealTypeEnumMap[instance.type]!,
      'macros': instance.macros,
      'calories': instance.calories,
      'imageUrl': instance.imageUrl,
      'ingredients': instance.ingredients,
      'loggedAt': instance.loggedAt.toIso8601String(),
      'isLogged': instance.isLogged,
    };

const _$MealTypeEnumMap = {
  MealType.breakfast: 'breakfast',
  MealType.lunch: 'lunch',
  MealType.dinner: 'dinner',
  MealType.snack: 'snack',
};

_$IngredientModelImpl _$$IngredientModelImplFromJson(
        Map<String, dynamic> json) =>
    _$IngredientModelImpl(
      name: json['name'] as String,
      quantity: (json['quantity'] as num).toDouble(),
      unit: json['unit'] as String,
      macros: MacroModel.fromJson(json['macros'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$IngredientModelImplToJson(
        _$IngredientModelImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'quantity': instance.quantity,
      'unit': instance.unit,
      'macros': instance.macros,
    };

_$DailyNutritionModelImpl _$$DailyNutritionModelImplFromJson(
        Map<String, dynamic> json) =>
    _$DailyNutritionModelImpl(
      date: DateTime.parse(json['date'] as String),
      calorieGoal: (json['calorieGoal'] as num?)?.toInt() ?? 2500,
      macroGoals:
          MacroModel.fromJson(json['macroGoals'] as Map<String, dynamic>),
      caloriesConsumed: (json['caloriesConsumed'] as num?)?.toInt() ?? 0,
      macrosConsumed:
          MacroModel.fromJson(json['macrosConsumed'] as Map<String, dynamic>),
      meals: (json['meals'] as List<dynamic>?)
              ?.map((e) => MealModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      waterLiters: (json['waterLiters'] as num?)?.toDouble() ?? 0,
      waterGoalLiters: (json['waterGoalLiters'] as num?)?.toDouble() ?? 3.0,
    );

Map<String, dynamic> _$$DailyNutritionModelImplToJson(
        _$DailyNutritionModelImpl instance) =>
    <String, dynamic>{
      'date': instance.date.toIso8601String(),
      'calorieGoal': instance.calorieGoal,
      'macroGoals': instance.macroGoals,
      'caloriesConsumed': instance.caloriesConsumed,
      'macrosConsumed': instance.macrosConsumed,
      'meals': instance.meals,
      'waterLiters': instance.waterLiters,
      'waterGoalLiters': instance.waterGoalLiters,
    };
