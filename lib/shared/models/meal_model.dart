import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';
import 'macro_model.dart';

part 'meal_model.freezed.dart';
part 'meal_model.g.dart';

const _uuid = Uuid();

@freezed
class MealModel with _$MealModel {
  const factory MealModel({
    required String id,
    required String name,
    required MealType type,
    required MacroModel macros,
    required int calories,
    String? imageUrl,
    @Default([]) List<IngredientModel> ingredients,
    required DateTime loggedAt,
    @Default(true) bool isLogged,
  }) = _MealModel;

  factory MealModel.fromJson(Map<String, dynamic> json) => _$MealModelFromJson(json);

  factory MealModel.create({
    required String name,
    required MealType type,
    required MacroModel macros,
    required int calories,
    List<IngredientModel> ingredients = const [],
    String? imageUrl,
  }) => MealModel(
    id: _uuid.v4(),
    name: name,
    type: type,
    macros: macros,
    calories: calories,
    ingredients: ingredients,
    imageUrl: imageUrl,
    loggedAt: DateTime.now(),
  );
}

enum MealType { breakfast, lunch, dinner, snack }

@freezed
class IngredientModel with _$IngredientModel {
  const factory IngredientModel({
    required String name,
    required double quantity,
    required String unit,
    required MacroModel macros,
  }) = _IngredientModel;

  factory IngredientModel.fromJson(Map<String, dynamic> json) => _$IngredientModelFromJson(json);
}

@freezed
class DailyNutritionModel with _$DailyNutritionModel {
  const factory DailyNutritionModel({
    required DateTime date,
    @Default(2500) int calorieGoal,
    required MacroModel macroGoals,
    @Default(0) int caloriesConsumed,
    required MacroModel macrosConsumed,
    @Default([]) List<MealModel> meals,
    @Default(0) double waterLiters,
    @Default(3.0) double waterGoalLiters,
  }) = _DailyNutritionModel;

  factory DailyNutritionModel.fromJson(Map<String, dynamic> json) => _$DailyNutritionModelFromJson(json);
}
