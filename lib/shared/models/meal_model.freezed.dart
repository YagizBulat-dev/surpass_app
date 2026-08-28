// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meal_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MealModel _$MealModelFromJson(Map<String, dynamic> json) {
  return _MealModel.fromJson(json);
}

/// @nodoc
mixin _$MealModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  MealType get type => throw _privateConstructorUsedError;
  MacroModel get macros => throw _privateConstructorUsedError;
  int get calories => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;
  List<IngredientModel> get ingredients => throw _privateConstructorUsedError;
  DateTime get loggedAt => throw _privateConstructorUsedError;
  bool get isLogged => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MealModelCopyWith<MealModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MealModelCopyWith<$Res> {
  factory $MealModelCopyWith(MealModel value, $Res Function(MealModel) then) =
      _$MealModelCopyWithImpl<$Res, MealModel>;
  @useResult
  $Res call(
      {String id,
      String name,
      MealType type,
      MacroModel macros,
      int calories,
      String? imageUrl,
      List<IngredientModel> ingredients,
      DateTime loggedAt,
      bool isLogged});

  $MacroModelCopyWith<$Res> get macros;
}

/// @nodoc
class _$MealModelCopyWithImpl<$Res, $Val extends MealModel>
    implements $MealModelCopyWith<$Res> {
  _$MealModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? type = null,
    Object? macros = null,
    Object? calories = null,
    Object? imageUrl = freezed,
    Object? ingredients = null,
    Object? loggedAt = null,
    Object? isLogged = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as MealType,
      macros: null == macros
          ? _value.macros
          : macros // ignore: cast_nullable_to_non_nullable
              as MacroModel,
      calories: null == calories
          ? _value.calories
          : calories // ignore: cast_nullable_to_non_nullable
              as int,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      ingredients: null == ingredients
          ? _value.ingredients
          : ingredients // ignore: cast_nullable_to_non_nullable
              as List<IngredientModel>,
      loggedAt: null == loggedAt
          ? _value.loggedAt
          : loggedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isLogged: null == isLogged
          ? _value.isLogged
          : isLogged // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $MacroModelCopyWith<$Res> get macros {
    return $MacroModelCopyWith<$Res>(_value.macros, (value) {
      return _then(_value.copyWith(macros: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MealModelImplCopyWith<$Res>
    implements $MealModelCopyWith<$Res> {
  factory _$$MealModelImplCopyWith(
          _$MealModelImpl value, $Res Function(_$MealModelImpl) then) =
      __$$MealModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      MealType type,
      MacroModel macros,
      int calories,
      String? imageUrl,
      List<IngredientModel> ingredients,
      DateTime loggedAt,
      bool isLogged});

  @override
  $MacroModelCopyWith<$Res> get macros;
}

/// @nodoc
class __$$MealModelImplCopyWithImpl<$Res>
    extends _$MealModelCopyWithImpl<$Res, _$MealModelImpl>
    implements _$$MealModelImplCopyWith<$Res> {
  __$$MealModelImplCopyWithImpl(
      _$MealModelImpl _value, $Res Function(_$MealModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? type = null,
    Object? macros = null,
    Object? calories = null,
    Object? imageUrl = freezed,
    Object? ingredients = null,
    Object? loggedAt = null,
    Object? isLogged = null,
  }) {
    return _then(_$MealModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as MealType,
      macros: null == macros
          ? _value.macros
          : macros // ignore: cast_nullable_to_non_nullable
              as MacroModel,
      calories: null == calories
          ? _value.calories
          : calories // ignore: cast_nullable_to_non_nullable
              as int,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      ingredients: null == ingredients
          ? _value._ingredients
          : ingredients // ignore: cast_nullable_to_non_nullable
              as List<IngredientModel>,
      loggedAt: null == loggedAt
          ? _value.loggedAt
          : loggedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isLogged: null == isLogged
          ? _value.isLogged
          : isLogged // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MealModelImpl implements _MealModel {
  const _$MealModelImpl(
      {required this.id,
      required this.name,
      required this.type,
      required this.macros,
      required this.calories,
      this.imageUrl,
      final List<IngredientModel> ingredients = const [],
      required this.loggedAt,
      this.isLogged = true})
      : _ingredients = ingredients;

  factory _$MealModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MealModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final MealType type;
  @override
  final MacroModel macros;
  @override
  final int calories;
  @override
  final String? imageUrl;
  final List<IngredientModel> _ingredients;
  @override
  @JsonKey()
  List<IngredientModel> get ingredients {
    if (_ingredients is EqualUnmodifiableListView) return _ingredients;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_ingredients);
  }

  @override
  final DateTime loggedAt;
  @override
  @JsonKey()
  final bool isLogged;

  @override
  String toString() {
    return 'MealModel(id: $id, name: $name, type: $type, macros: $macros, calories: $calories, imageUrl: $imageUrl, ingredients: $ingredients, loggedAt: $loggedAt, isLogged: $isLogged)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MealModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.macros, macros) || other.macros == macros) &&
            (identical(other.calories, calories) ||
                other.calories == calories) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            const DeepCollectionEquality()
                .equals(other._ingredients, _ingredients) &&
            (identical(other.loggedAt, loggedAt) ||
                other.loggedAt == loggedAt) &&
            (identical(other.isLogged, isLogged) ||
                other.isLogged == isLogged));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      type,
      macros,
      calories,
      imageUrl,
      const DeepCollectionEquality().hash(_ingredients),
      loggedAt,
      isLogged);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MealModelImplCopyWith<_$MealModelImpl> get copyWith =>
      __$$MealModelImplCopyWithImpl<_$MealModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MealModelImplToJson(
      this,
    );
  }
}

abstract class _MealModel implements MealModel {
  const factory _MealModel(
      {required final String id,
      required final String name,
      required final MealType type,
      required final MacroModel macros,
      required final int calories,
      final String? imageUrl,
      final List<IngredientModel> ingredients,
      required final DateTime loggedAt,
      final bool isLogged}) = _$MealModelImpl;

  factory _MealModel.fromJson(Map<String, dynamic> json) =
      _$MealModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  MealType get type;
  @override
  MacroModel get macros;
  @override
  int get calories;
  @override
  String? get imageUrl;
  @override
  List<IngredientModel> get ingredients;
  @override
  DateTime get loggedAt;
  @override
  bool get isLogged;
  @override
  @JsonKey(ignore: true)
  _$$MealModelImplCopyWith<_$MealModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

IngredientModel _$IngredientModelFromJson(Map<String, dynamic> json) {
  return _IngredientModel.fromJson(json);
}

/// @nodoc
mixin _$IngredientModel {
  String get name => throw _privateConstructorUsedError;
  double get quantity => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  MacroModel get macros => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $IngredientModelCopyWith<IngredientModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IngredientModelCopyWith<$Res> {
  factory $IngredientModelCopyWith(
          IngredientModel value, $Res Function(IngredientModel) then) =
      _$IngredientModelCopyWithImpl<$Res, IngredientModel>;
  @useResult
  $Res call({String name, double quantity, String unit, MacroModel macros});

  $MacroModelCopyWith<$Res> get macros;
}

/// @nodoc
class _$IngredientModelCopyWithImpl<$Res, $Val extends IngredientModel>
    implements $IngredientModelCopyWith<$Res> {
  _$IngredientModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? quantity = null,
    Object? unit = null,
    Object? macros = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      macros: null == macros
          ? _value.macros
          : macros // ignore: cast_nullable_to_non_nullable
              as MacroModel,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $MacroModelCopyWith<$Res> get macros {
    return $MacroModelCopyWith<$Res>(_value.macros, (value) {
      return _then(_value.copyWith(macros: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$IngredientModelImplCopyWith<$Res>
    implements $IngredientModelCopyWith<$Res> {
  factory _$$IngredientModelImplCopyWith(_$IngredientModelImpl value,
          $Res Function(_$IngredientModelImpl) then) =
      __$$IngredientModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, double quantity, String unit, MacroModel macros});

  @override
  $MacroModelCopyWith<$Res> get macros;
}

/// @nodoc
class __$$IngredientModelImplCopyWithImpl<$Res>
    extends _$IngredientModelCopyWithImpl<$Res, _$IngredientModelImpl>
    implements _$$IngredientModelImplCopyWith<$Res> {
  __$$IngredientModelImplCopyWithImpl(
      _$IngredientModelImpl _value, $Res Function(_$IngredientModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? quantity = null,
    Object? unit = null,
    Object? macros = null,
  }) {
    return _then(_$IngredientModelImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      macros: null == macros
          ? _value.macros
          : macros // ignore: cast_nullable_to_non_nullable
              as MacroModel,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$IngredientModelImpl implements _IngredientModel {
  const _$IngredientModelImpl(
      {required this.name,
      required this.quantity,
      required this.unit,
      required this.macros});

  factory _$IngredientModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$IngredientModelImplFromJson(json);

  @override
  final String name;
  @override
  final double quantity;
  @override
  final String unit;
  @override
  final MacroModel macros;

  @override
  String toString() {
    return 'IngredientModel(name: $name, quantity: $quantity, unit: $unit, macros: $macros)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IngredientModelImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.macros, macros) || other.macros == macros));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, name, quantity, unit, macros);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$IngredientModelImplCopyWith<_$IngredientModelImpl> get copyWith =>
      __$$IngredientModelImplCopyWithImpl<_$IngredientModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$IngredientModelImplToJson(
      this,
    );
  }
}

abstract class _IngredientModel implements IngredientModel {
  const factory _IngredientModel(
      {required final String name,
      required final double quantity,
      required final String unit,
      required final MacroModel macros}) = _$IngredientModelImpl;

  factory _IngredientModel.fromJson(Map<String, dynamic> json) =
      _$IngredientModelImpl.fromJson;

  @override
  String get name;
  @override
  double get quantity;
  @override
  String get unit;
  @override
  MacroModel get macros;
  @override
  @JsonKey(ignore: true)
  _$$IngredientModelImplCopyWith<_$IngredientModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DailyNutritionModel _$DailyNutritionModelFromJson(Map<String, dynamic> json) {
  return _DailyNutritionModel.fromJson(json);
}

/// @nodoc
mixin _$DailyNutritionModel {
  DateTime get date => throw _privateConstructorUsedError;
  int get calorieGoal => throw _privateConstructorUsedError;
  MacroModel get macroGoals => throw _privateConstructorUsedError;
  int get caloriesConsumed => throw _privateConstructorUsedError;
  MacroModel get macrosConsumed => throw _privateConstructorUsedError;
  List<MealModel> get meals => throw _privateConstructorUsedError;
  double get waterLiters => throw _privateConstructorUsedError;
  double get waterGoalLiters => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DailyNutritionModelCopyWith<DailyNutritionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DailyNutritionModelCopyWith<$Res> {
  factory $DailyNutritionModelCopyWith(
          DailyNutritionModel value, $Res Function(DailyNutritionModel) then) =
      _$DailyNutritionModelCopyWithImpl<$Res, DailyNutritionModel>;
  @useResult
  $Res call(
      {DateTime date,
      int calorieGoal,
      MacroModel macroGoals,
      int caloriesConsumed,
      MacroModel macrosConsumed,
      List<MealModel> meals,
      double waterLiters,
      double waterGoalLiters});

  $MacroModelCopyWith<$Res> get macroGoals;
  $MacroModelCopyWith<$Res> get macrosConsumed;
}

/// @nodoc
class _$DailyNutritionModelCopyWithImpl<$Res, $Val extends DailyNutritionModel>
    implements $DailyNutritionModelCopyWith<$Res> {
  _$DailyNutritionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? calorieGoal = null,
    Object? macroGoals = null,
    Object? caloriesConsumed = null,
    Object? macrosConsumed = null,
    Object? meals = null,
    Object? waterLiters = null,
    Object? waterGoalLiters = null,
  }) {
    return _then(_value.copyWith(
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      calorieGoal: null == calorieGoal
          ? _value.calorieGoal
          : calorieGoal // ignore: cast_nullable_to_non_nullable
              as int,
      macroGoals: null == macroGoals
          ? _value.macroGoals
          : macroGoals // ignore: cast_nullable_to_non_nullable
              as MacroModel,
      caloriesConsumed: null == caloriesConsumed
          ? _value.caloriesConsumed
          : caloriesConsumed // ignore: cast_nullable_to_non_nullable
              as int,
      macrosConsumed: null == macrosConsumed
          ? _value.macrosConsumed
          : macrosConsumed // ignore: cast_nullable_to_non_nullable
              as MacroModel,
      meals: null == meals
          ? _value.meals
          : meals // ignore: cast_nullable_to_non_nullable
              as List<MealModel>,
      waterLiters: null == waterLiters
          ? _value.waterLiters
          : waterLiters // ignore: cast_nullable_to_non_nullable
              as double,
      waterGoalLiters: null == waterGoalLiters
          ? _value.waterGoalLiters
          : waterGoalLiters // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $MacroModelCopyWith<$Res> get macroGoals {
    return $MacroModelCopyWith<$Res>(_value.macroGoals, (value) {
      return _then(_value.copyWith(macroGoals: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $MacroModelCopyWith<$Res> get macrosConsumed {
    return $MacroModelCopyWith<$Res>(_value.macrosConsumed, (value) {
      return _then(_value.copyWith(macrosConsumed: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$DailyNutritionModelImplCopyWith<$Res>
    implements $DailyNutritionModelCopyWith<$Res> {
  factory _$$DailyNutritionModelImplCopyWith(_$DailyNutritionModelImpl value,
          $Res Function(_$DailyNutritionModelImpl) then) =
      __$$DailyNutritionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {DateTime date,
      int calorieGoal,
      MacroModel macroGoals,
      int caloriesConsumed,
      MacroModel macrosConsumed,
      List<MealModel> meals,
      double waterLiters,
      double waterGoalLiters});

  @override
  $MacroModelCopyWith<$Res> get macroGoals;
  @override
  $MacroModelCopyWith<$Res> get macrosConsumed;
}

/// @nodoc
class __$$DailyNutritionModelImplCopyWithImpl<$Res>
    extends _$DailyNutritionModelCopyWithImpl<$Res, _$DailyNutritionModelImpl>
    implements _$$DailyNutritionModelImplCopyWith<$Res> {
  __$$DailyNutritionModelImplCopyWithImpl(_$DailyNutritionModelImpl _value,
      $Res Function(_$DailyNutritionModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? calorieGoal = null,
    Object? macroGoals = null,
    Object? caloriesConsumed = null,
    Object? macrosConsumed = null,
    Object? meals = null,
    Object? waterLiters = null,
    Object? waterGoalLiters = null,
  }) {
    return _then(_$DailyNutritionModelImpl(
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      calorieGoal: null == calorieGoal
          ? _value.calorieGoal
          : calorieGoal // ignore: cast_nullable_to_non_nullable
              as int,
      macroGoals: null == macroGoals
          ? _value.macroGoals
          : macroGoals // ignore: cast_nullable_to_non_nullable
              as MacroModel,
      caloriesConsumed: null == caloriesConsumed
          ? _value.caloriesConsumed
          : caloriesConsumed // ignore: cast_nullable_to_non_nullable
              as int,
      macrosConsumed: null == macrosConsumed
          ? _value.macrosConsumed
          : macrosConsumed // ignore: cast_nullable_to_non_nullable
              as MacroModel,
      meals: null == meals
          ? _value._meals
          : meals // ignore: cast_nullable_to_non_nullable
              as List<MealModel>,
      waterLiters: null == waterLiters
          ? _value.waterLiters
          : waterLiters // ignore: cast_nullable_to_non_nullable
              as double,
      waterGoalLiters: null == waterGoalLiters
          ? _value.waterGoalLiters
          : waterGoalLiters // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DailyNutritionModelImpl implements _DailyNutritionModel {
  const _$DailyNutritionModelImpl(
      {required this.date,
      this.calorieGoal = 2500,
      required this.macroGoals,
      this.caloriesConsumed = 0,
      required this.macrosConsumed,
      final List<MealModel> meals = const [],
      this.waterLiters = 0,
      this.waterGoalLiters = 3.0})
      : _meals = meals;

  factory _$DailyNutritionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DailyNutritionModelImplFromJson(json);

  @override
  final DateTime date;
  @override
  @JsonKey()
  final int calorieGoal;
  @override
  final MacroModel macroGoals;
  @override
  @JsonKey()
  final int caloriesConsumed;
  @override
  final MacroModel macrosConsumed;
  final List<MealModel> _meals;
  @override
  @JsonKey()
  List<MealModel> get meals {
    if (_meals is EqualUnmodifiableListView) return _meals;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_meals);
  }

  @override
  @JsonKey()
  final double waterLiters;
  @override
  @JsonKey()
  final double waterGoalLiters;

  @override
  String toString() {
    return 'DailyNutritionModel(date: $date, calorieGoal: $calorieGoal, macroGoals: $macroGoals, caloriesConsumed: $caloriesConsumed, macrosConsumed: $macrosConsumed, meals: $meals, waterLiters: $waterLiters, waterGoalLiters: $waterGoalLiters)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DailyNutritionModelImpl &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.calorieGoal, calorieGoal) ||
                other.calorieGoal == calorieGoal) &&
            (identical(other.macroGoals, macroGoals) ||
                other.macroGoals == macroGoals) &&
            (identical(other.caloriesConsumed, caloriesConsumed) ||
                other.caloriesConsumed == caloriesConsumed) &&
            (identical(other.macrosConsumed, macrosConsumed) ||
                other.macrosConsumed == macrosConsumed) &&
            const DeepCollectionEquality().equals(other._meals, _meals) &&
            (identical(other.waterLiters, waterLiters) ||
                other.waterLiters == waterLiters) &&
            (identical(other.waterGoalLiters, waterGoalLiters) ||
                other.waterGoalLiters == waterGoalLiters));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      date,
      calorieGoal,
      macroGoals,
      caloriesConsumed,
      macrosConsumed,
      const DeepCollectionEquality().hash(_meals),
      waterLiters,
      waterGoalLiters);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DailyNutritionModelImplCopyWith<_$DailyNutritionModelImpl> get copyWith =>
      __$$DailyNutritionModelImplCopyWithImpl<_$DailyNutritionModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DailyNutritionModelImplToJson(
      this,
    );
  }
}

abstract class _DailyNutritionModel implements DailyNutritionModel {
  const factory _DailyNutritionModel(
      {required final DateTime date,
      final int calorieGoal,
      required final MacroModel macroGoals,
      final int caloriesConsumed,
      required final MacroModel macrosConsumed,
      final List<MealModel> meals,
      final double waterLiters,
      final double waterGoalLiters}) = _$DailyNutritionModelImpl;

  factory _DailyNutritionModel.fromJson(Map<String, dynamic> json) =
      _$DailyNutritionModelImpl.fromJson;

  @override
  DateTime get date;
  @override
  int get calorieGoal;
  @override
  MacroModel get macroGoals;
  @override
  int get caloriesConsumed;
  @override
  MacroModel get macrosConsumed;
  @override
  List<MealModel> get meals;
  @override
  double get waterLiters;
  @override
  double get waterGoalLiters;
  @override
  @JsonKey(ignore: true)
  _$$DailyNutritionModelImplCopyWith<_$DailyNutritionModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
