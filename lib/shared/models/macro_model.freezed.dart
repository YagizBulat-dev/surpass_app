// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'macro_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MacroModel _$MacroModelFromJson(Map<String, dynamic> json) {
  return _MacroModel.fromJson(json);
}

/// @nodoc
mixin _$MacroModel {
  double get protein => throw _privateConstructorUsedError;
  double get carbs => throw _privateConstructorUsedError;
  double get fat => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MacroModelCopyWith<MacroModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MacroModelCopyWith<$Res> {
  factory $MacroModelCopyWith(
          MacroModel value, $Res Function(MacroModel) then) =
      _$MacroModelCopyWithImpl<$Res, MacroModel>;
  @useResult
  $Res call({double protein, double carbs, double fat});
}

/// @nodoc
class _$MacroModelCopyWithImpl<$Res, $Val extends MacroModel>
    implements $MacroModelCopyWith<$Res> {
  _$MacroModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? protein = null,
    Object? carbs = null,
    Object? fat = null,
  }) {
    return _then(_value.copyWith(
      protein: null == protein
          ? _value.protein
          : protein // ignore: cast_nullable_to_non_nullable
              as double,
      carbs: null == carbs
          ? _value.carbs
          : carbs // ignore: cast_nullable_to_non_nullable
              as double,
      fat: null == fat
          ? _value.fat
          : fat // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MacroModelImplCopyWith<$Res>
    implements $MacroModelCopyWith<$Res> {
  factory _$$MacroModelImplCopyWith(
          _$MacroModelImpl value, $Res Function(_$MacroModelImpl) then) =
      __$$MacroModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double protein, double carbs, double fat});
}

/// @nodoc
class __$$MacroModelImplCopyWithImpl<$Res>
    extends _$MacroModelCopyWithImpl<$Res, _$MacroModelImpl>
    implements _$$MacroModelImplCopyWith<$Res> {
  __$$MacroModelImplCopyWithImpl(
      _$MacroModelImpl _value, $Res Function(_$MacroModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? protein = null,
    Object? carbs = null,
    Object? fat = null,
  }) {
    return _then(_$MacroModelImpl(
      protein: null == protein
          ? _value.protein
          : protein // ignore: cast_nullable_to_non_nullable
              as double,
      carbs: null == carbs
          ? _value.carbs
          : carbs // ignore: cast_nullable_to_non_nullable
              as double,
      fat: null == fat
          ? _value.fat
          : fat // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MacroModelImpl implements _MacroModel {
  const _$MacroModelImpl({this.protein = 0, this.carbs = 0, this.fat = 0});

  factory _$MacroModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MacroModelImplFromJson(json);

  @override
  @JsonKey()
  final double protein;
  @override
  @JsonKey()
  final double carbs;
  @override
  @JsonKey()
  final double fat;

  @override
  String toString() {
    return 'MacroModel(protein: $protein, carbs: $carbs, fat: $fat)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MacroModelImpl &&
            (identical(other.protein, protein) || other.protein == protein) &&
            (identical(other.carbs, carbs) || other.carbs == carbs) &&
            (identical(other.fat, fat) || other.fat == fat));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, protein, carbs, fat);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MacroModelImplCopyWith<_$MacroModelImpl> get copyWith =>
      __$$MacroModelImplCopyWithImpl<_$MacroModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MacroModelImplToJson(
      this,
    );
  }
}

abstract class _MacroModel implements MacroModel {
  const factory _MacroModel(
      {final double protein,
      final double carbs,
      final double fat}) = _$MacroModelImpl;

  factory _MacroModel.fromJson(Map<String, dynamic> json) =
      _$MacroModelImpl.fromJson;

  @override
  double get protein;
  @override
  double get carbs;
  @override
  double get fat;
  @override
  @JsonKey(ignore: true)
  _$$MacroModelImplCopyWith<_$MacroModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
