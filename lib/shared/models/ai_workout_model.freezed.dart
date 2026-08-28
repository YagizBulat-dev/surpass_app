// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ai_workout_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AiWorkoutModel _$AiWorkoutModelFromJson(Map<String, dynamic> json) {
  return _AiWorkoutModel.fromJson(json);
}

/// @nodoc
mixin _$AiWorkoutModel {
  String get workoutTitle => throw _privateConstructorUsedError;
  int get estimatedDurationMin => throw _privateConstructorUsedError;
  List<String> get targetMuscles => throw _privateConstructorUsedError;
  List<AiExerciseModel> get exercises => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AiWorkoutModelCopyWith<AiWorkoutModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AiWorkoutModelCopyWith<$Res> {
  factory $AiWorkoutModelCopyWith(
          AiWorkoutModel value, $Res Function(AiWorkoutModel) then) =
      _$AiWorkoutModelCopyWithImpl<$Res, AiWorkoutModel>;
  @useResult
  $Res call(
      {String workoutTitle,
      int estimatedDurationMin,
      List<String> targetMuscles,
      List<AiExerciseModel> exercises});
}

/// @nodoc
class _$AiWorkoutModelCopyWithImpl<$Res, $Val extends AiWorkoutModel>
    implements $AiWorkoutModelCopyWith<$Res> {
  _$AiWorkoutModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? workoutTitle = null,
    Object? estimatedDurationMin = null,
    Object? targetMuscles = null,
    Object? exercises = null,
  }) {
    return _then(_value.copyWith(
      workoutTitle: null == workoutTitle
          ? _value.workoutTitle
          : workoutTitle // ignore: cast_nullable_to_non_nullable
              as String,
      estimatedDurationMin: null == estimatedDurationMin
          ? _value.estimatedDurationMin
          : estimatedDurationMin // ignore: cast_nullable_to_non_nullable
              as int,
      targetMuscles: null == targetMuscles
          ? _value.targetMuscles
          : targetMuscles // ignore: cast_nullable_to_non_nullable
              as List<String>,
      exercises: null == exercises
          ? _value.exercises
          : exercises // ignore: cast_nullable_to_non_nullable
              as List<AiExerciseModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AiWorkoutModelImplCopyWith<$Res>
    implements $AiWorkoutModelCopyWith<$Res> {
  factory _$$AiWorkoutModelImplCopyWith(_$AiWorkoutModelImpl value,
          $Res Function(_$AiWorkoutModelImpl) then) =
      __$$AiWorkoutModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String workoutTitle,
      int estimatedDurationMin,
      List<String> targetMuscles,
      List<AiExerciseModel> exercises});
}

/// @nodoc
class __$$AiWorkoutModelImplCopyWithImpl<$Res>
    extends _$AiWorkoutModelCopyWithImpl<$Res, _$AiWorkoutModelImpl>
    implements _$$AiWorkoutModelImplCopyWith<$Res> {
  __$$AiWorkoutModelImplCopyWithImpl(
      _$AiWorkoutModelImpl _value, $Res Function(_$AiWorkoutModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? workoutTitle = null,
    Object? estimatedDurationMin = null,
    Object? targetMuscles = null,
    Object? exercises = null,
  }) {
    return _then(_$AiWorkoutModelImpl(
      workoutTitle: null == workoutTitle
          ? _value.workoutTitle
          : workoutTitle // ignore: cast_nullable_to_non_nullable
              as String,
      estimatedDurationMin: null == estimatedDurationMin
          ? _value.estimatedDurationMin
          : estimatedDurationMin // ignore: cast_nullable_to_non_nullable
              as int,
      targetMuscles: null == targetMuscles
          ? _value._targetMuscles
          : targetMuscles // ignore: cast_nullable_to_non_nullable
              as List<String>,
      exercises: null == exercises
          ? _value._exercises
          : exercises // ignore: cast_nullable_to_non_nullable
              as List<AiExerciseModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AiWorkoutModelImpl implements _AiWorkoutModel {
  const _$AiWorkoutModelImpl(
      {required this.workoutTitle,
      required this.estimatedDurationMin,
      required final List<String> targetMuscles,
      required final List<AiExerciseModel> exercises})
      : _targetMuscles = targetMuscles,
        _exercises = exercises;

  factory _$AiWorkoutModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AiWorkoutModelImplFromJson(json);

  @override
  final String workoutTitle;
  @override
  final int estimatedDurationMin;
  final List<String> _targetMuscles;
  @override
  List<String> get targetMuscles {
    if (_targetMuscles is EqualUnmodifiableListView) return _targetMuscles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_targetMuscles);
  }

  final List<AiExerciseModel> _exercises;
  @override
  List<AiExerciseModel> get exercises {
    if (_exercises is EqualUnmodifiableListView) return _exercises;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_exercises);
  }

  @override
  String toString() {
    return 'AiWorkoutModel(workoutTitle: $workoutTitle, estimatedDurationMin: $estimatedDurationMin, targetMuscles: $targetMuscles, exercises: $exercises)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AiWorkoutModelImpl &&
            (identical(other.workoutTitle, workoutTitle) ||
                other.workoutTitle == workoutTitle) &&
            (identical(other.estimatedDurationMin, estimatedDurationMin) ||
                other.estimatedDurationMin == estimatedDurationMin) &&
            const DeepCollectionEquality()
                .equals(other._targetMuscles, _targetMuscles) &&
            const DeepCollectionEquality()
                .equals(other._exercises, _exercises));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      workoutTitle,
      estimatedDurationMin,
      const DeepCollectionEquality().hash(_targetMuscles),
      const DeepCollectionEquality().hash(_exercises));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AiWorkoutModelImplCopyWith<_$AiWorkoutModelImpl> get copyWith =>
      __$$AiWorkoutModelImplCopyWithImpl<_$AiWorkoutModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AiWorkoutModelImplToJson(
      this,
    );
  }
}

abstract class _AiWorkoutModel implements AiWorkoutModel {
  const factory _AiWorkoutModel(
      {required final String workoutTitle,
      required final int estimatedDurationMin,
      required final List<String> targetMuscles,
      required final List<AiExerciseModel> exercises}) = _$AiWorkoutModelImpl;

  factory _AiWorkoutModel.fromJson(Map<String, dynamic> json) =
      _$AiWorkoutModelImpl.fromJson;

  @override
  String get workoutTitle;
  @override
  int get estimatedDurationMin;
  @override
  List<String> get targetMuscles;
  @override
  List<AiExerciseModel> get exercises;
  @override
  @JsonKey(ignore: true)
  _$$AiWorkoutModelImplCopyWith<_$AiWorkoutModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AiExerciseModel _$AiExerciseModelFromJson(Map<String, dynamic> json) {
  return _AiExerciseModel.fromJson(json);
}

/// @nodoc
mixin _$AiExerciseModel {
  String get name => throw _privateConstructorUsedError;
  int get sets => throw _privateConstructorUsedError;
  int get reps => throw _privateConstructorUsedError;
  int get restSeconds => throw _privateConstructorUsedError;
  String get coachingTip => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AiExerciseModelCopyWith<AiExerciseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AiExerciseModelCopyWith<$Res> {
  factory $AiExerciseModelCopyWith(
          AiExerciseModel value, $Res Function(AiExerciseModel) then) =
      _$AiExerciseModelCopyWithImpl<$Res, AiExerciseModel>;
  @useResult
  $Res call(
      {String name, int sets, int reps, int restSeconds, String coachingTip});
}

/// @nodoc
class _$AiExerciseModelCopyWithImpl<$Res, $Val extends AiExerciseModel>
    implements $AiExerciseModelCopyWith<$Res> {
  _$AiExerciseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? sets = null,
    Object? reps = null,
    Object? restSeconds = null,
    Object? coachingTip = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      sets: null == sets
          ? _value.sets
          : sets // ignore: cast_nullable_to_non_nullable
              as int,
      reps: null == reps
          ? _value.reps
          : reps // ignore: cast_nullable_to_non_nullable
              as int,
      restSeconds: null == restSeconds
          ? _value.restSeconds
          : restSeconds // ignore: cast_nullable_to_non_nullable
              as int,
      coachingTip: null == coachingTip
          ? _value.coachingTip
          : coachingTip // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AiExerciseModelImplCopyWith<$Res>
    implements $AiExerciseModelCopyWith<$Res> {
  factory _$$AiExerciseModelImplCopyWith(_$AiExerciseModelImpl value,
          $Res Function(_$AiExerciseModelImpl) then) =
      __$$AiExerciseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String name, int sets, int reps, int restSeconds, String coachingTip});
}

/// @nodoc
class __$$AiExerciseModelImplCopyWithImpl<$Res>
    extends _$AiExerciseModelCopyWithImpl<$Res, _$AiExerciseModelImpl>
    implements _$$AiExerciseModelImplCopyWith<$Res> {
  __$$AiExerciseModelImplCopyWithImpl(
      _$AiExerciseModelImpl _value, $Res Function(_$AiExerciseModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? sets = null,
    Object? reps = null,
    Object? restSeconds = null,
    Object? coachingTip = null,
  }) {
    return _then(_$AiExerciseModelImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      sets: null == sets
          ? _value.sets
          : sets // ignore: cast_nullable_to_non_nullable
              as int,
      reps: null == reps
          ? _value.reps
          : reps // ignore: cast_nullable_to_non_nullable
              as int,
      restSeconds: null == restSeconds
          ? _value.restSeconds
          : restSeconds // ignore: cast_nullable_to_non_nullable
              as int,
      coachingTip: null == coachingTip
          ? _value.coachingTip
          : coachingTip // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AiExerciseModelImpl implements _AiExerciseModel {
  const _$AiExerciseModelImpl(
      {required this.name,
      required this.sets,
      required this.reps,
      required this.restSeconds,
      required this.coachingTip});

  factory _$AiExerciseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AiExerciseModelImplFromJson(json);

  @override
  final String name;
  @override
  final int sets;
  @override
  final int reps;
  @override
  final int restSeconds;
  @override
  final String coachingTip;

  @override
  String toString() {
    return 'AiExerciseModel(name: $name, sets: $sets, reps: $reps, restSeconds: $restSeconds, coachingTip: $coachingTip)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AiExerciseModelImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.sets, sets) || other.sets == sets) &&
            (identical(other.reps, reps) || other.reps == reps) &&
            (identical(other.restSeconds, restSeconds) ||
                other.restSeconds == restSeconds) &&
            (identical(other.coachingTip, coachingTip) ||
                other.coachingTip == coachingTip));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, name, sets, reps, restSeconds, coachingTip);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AiExerciseModelImplCopyWith<_$AiExerciseModelImpl> get copyWith =>
      __$$AiExerciseModelImplCopyWithImpl<_$AiExerciseModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AiExerciseModelImplToJson(
      this,
    );
  }
}

abstract class _AiExerciseModel implements AiExerciseModel {
  const factory _AiExerciseModel(
      {required final String name,
      required final int sets,
      required final int reps,
      required final int restSeconds,
      required final String coachingTip}) = _$AiExerciseModelImpl;

  factory _AiExerciseModel.fromJson(Map<String, dynamic> json) =
      _$AiExerciseModelImpl.fromJson;

  @override
  String get name;
  @override
  int get sets;
  @override
  int get reps;
  @override
  int get restSeconds;
  @override
  String get coachingTip;
  @override
  @JsonKey(ignore: true)
  _$$AiExerciseModelImplCopyWith<_$AiExerciseModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
