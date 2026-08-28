// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workout_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

WorkoutModel _$WorkoutModelFromJson(Map<String, dynamic> json) {
  return _WorkoutModel.fromJson(json);
}

/// @nodoc
mixin _$WorkoutModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get focus => throw _privateConstructorUsedError;
  int get estimatedDurationMinutes => throw _privateConstructorUsedError;
  int get estimatedCalorieBurn => throw _privateConstructorUsedError;
  List<ExerciseModel> get exercises => throw _privateConstructorUsedError;
  Difficulty get difficulty => throw _privateConstructorUsedError;
  DateTime? get scheduledDate => throw _privateConstructorUsedError;
  bool get isCompleted => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $WorkoutModelCopyWith<WorkoutModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkoutModelCopyWith<$Res> {
  factory $WorkoutModelCopyWith(
          WorkoutModel value, $Res Function(WorkoutModel) then) =
      _$WorkoutModelCopyWithImpl<$Res, WorkoutModel>;
  @useResult
  $Res call(
      {String id,
      String name,
      String focus,
      int estimatedDurationMinutes,
      int estimatedCalorieBurn,
      List<ExerciseModel> exercises,
      Difficulty difficulty,
      DateTime? scheduledDate,
      bool isCompleted});
}

/// @nodoc
class _$WorkoutModelCopyWithImpl<$Res, $Val extends WorkoutModel>
    implements $WorkoutModelCopyWith<$Res> {
  _$WorkoutModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? focus = null,
    Object? estimatedDurationMinutes = null,
    Object? estimatedCalorieBurn = null,
    Object? exercises = null,
    Object? difficulty = null,
    Object? scheduledDate = freezed,
    Object? isCompleted = null,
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
      focus: null == focus
          ? _value.focus
          : focus // ignore: cast_nullable_to_non_nullable
              as String,
      estimatedDurationMinutes: null == estimatedDurationMinutes
          ? _value.estimatedDurationMinutes
          : estimatedDurationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      estimatedCalorieBurn: null == estimatedCalorieBurn
          ? _value.estimatedCalorieBurn
          : estimatedCalorieBurn // ignore: cast_nullable_to_non_nullable
              as int,
      exercises: null == exercises
          ? _value.exercises
          : exercises // ignore: cast_nullable_to_non_nullable
              as List<ExerciseModel>,
      difficulty: null == difficulty
          ? _value.difficulty
          : difficulty // ignore: cast_nullable_to_non_nullable
              as Difficulty,
      scheduledDate: freezed == scheduledDate
          ? _value.scheduledDate
          : scheduledDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WorkoutModelImplCopyWith<$Res>
    implements $WorkoutModelCopyWith<$Res> {
  factory _$$WorkoutModelImplCopyWith(
          _$WorkoutModelImpl value, $Res Function(_$WorkoutModelImpl) then) =
      __$$WorkoutModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String focus,
      int estimatedDurationMinutes,
      int estimatedCalorieBurn,
      List<ExerciseModel> exercises,
      Difficulty difficulty,
      DateTime? scheduledDate,
      bool isCompleted});
}

/// @nodoc
class __$$WorkoutModelImplCopyWithImpl<$Res>
    extends _$WorkoutModelCopyWithImpl<$Res, _$WorkoutModelImpl>
    implements _$$WorkoutModelImplCopyWith<$Res> {
  __$$WorkoutModelImplCopyWithImpl(
      _$WorkoutModelImpl _value, $Res Function(_$WorkoutModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? focus = null,
    Object? estimatedDurationMinutes = null,
    Object? estimatedCalorieBurn = null,
    Object? exercises = null,
    Object? difficulty = null,
    Object? scheduledDate = freezed,
    Object? isCompleted = null,
  }) {
    return _then(_$WorkoutModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      focus: null == focus
          ? _value.focus
          : focus // ignore: cast_nullable_to_non_nullable
              as String,
      estimatedDurationMinutes: null == estimatedDurationMinutes
          ? _value.estimatedDurationMinutes
          : estimatedDurationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      estimatedCalorieBurn: null == estimatedCalorieBurn
          ? _value.estimatedCalorieBurn
          : estimatedCalorieBurn // ignore: cast_nullable_to_non_nullable
              as int,
      exercises: null == exercises
          ? _value._exercises
          : exercises // ignore: cast_nullable_to_non_nullable
              as List<ExerciseModel>,
      difficulty: null == difficulty
          ? _value.difficulty
          : difficulty // ignore: cast_nullable_to_non_nullable
              as Difficulty,
      scheduledDate: freezed == scheduledDate
          ? _value.scheduledDate
          : scheduledDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkoutModelImpl implements _WorkoutModel {
  const _$WorkoutModelImpl(
      {required this.id,
      required this.name,
      required this.focus,
      this.estimatedDurationMinutes = 0,
      this.estimatedCalorieBurn = 0,
      final List<ExerciseModel> exercises = const [],
      this.difficulty = Difficulty.intermediate,
      this.scheduledDate,
      this.isCompleted = false})
      : _exercises = exercises;

  factory _$WorkoutModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkoutModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String focus;
  @override
  @JsonKey()
  final int estimatedDurationMinutes;
  @override
  @JsonKey()
  final int estimatedCalorieBurn;
  final List<ExerciseModel> _exercises;
  @override
  @JsonKey()
  List<ExerciseModel> get exercises {
    if (_exercises is EqualUnmodifiableListView) return _exercises;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_exercises);
  }

  @override
  @JsonKey()
  final Difficulty difficulty;
  @override
  final DateTime? scheduledDate;
  @override
  @JsonKey()
  final bool isCompleted;

  @override
  String toString() {
    return 'WorkoutModel(id: $id, name: $name, focus: $focus, estimatedDurationMinutes: $estimatedDurationMinutes, estimatedCalorieBurn: $estimatedCalorieBurn, exercises: $exercises, difficulty: $difficulty, scheduledDate: $scheduledDate, isCompleted: $isCompleted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkoutModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.focus, focus) || other.focus == focus) &&
            (identical(
                    other.estimatedDurationMinutes, estimatedDurationMinutes) ||
                other.estimatedDurationMinutes == estimatedDurationMinutes) &&
            (identical(other.estimatedCalorieBurn, estimatedCalorieBurn) ||
                other.estimatedCalorieBurn == estimatedCalorieBurn) &&
            const DeepCollectionEquality()
                .equals(other._exercises, _exercises) &&
            (identical(other.difficulty, difficulty) ||
                other.difficulty == difficulty) &&
            (identical(other.scheduledDate, scheduledDate) ||
                other.scheduledDate == scheduledDate) &&
            (identical(other.isCompleted, isCompleted) ||
                other.isCompleted == isCompleted));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      focus,
      estimatedDurationMinutes,
      estimatedCalorieBurn,
      const DeepCollectionEquality().hash(_exercises),
      difficulty,
      scheduledDate,
      isCompleted);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkoutModelImplCopyWith<_$WorkoutModelImpl> get copyWith =>
      __$$WorkoutModelImplCopyWithImpl<_$WorkoutModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkoutModelImplToJson(
      this,
    );
  }
}

abstract class _WorkoutModel implements WorkoutModel {
  const factory _WorkoutModel(
      {required final String id,
      required final String name,
      required final String focus,
      final int estimatedDurationMinutes,
      final int estimatedCalorieBurn,
      final List<ExerciseModel> exercises,
      final Difficulty difficulty,
      final DateTime? scheduledDate,
      final bool isCompleted}) = _$WorkoutModelImpl;

  factory _WorkoutModel.fromJson(Map<String, dynamic> json) =
      _$WorkoutModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get focus;
  @override
  int get estimatedDurationMinutes;
  @override
  int get estimatedCalorieBurn;
  @override
  List<ExerciseModel> get exercises;
  @override
  Difficulty get difficulty;
  @override
  DateTime? get scheduledDate;
  @override
  bool get isCompleted;
  @override
  @JsonKey(ignore: true)
  _$$WorkoutModelImplCopyWith<_$WorkoutModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ExerciseModel _$ExerciseModelFromJson(Map<String, dynamic> json) {
  return _ExerciseModel.fromJson(json);
}

/// @nodoc
mixin _$ExerciseModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  List<String> get muscleGroups => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String? get videoUrl => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;
  List<SetModel> get sets => throw _privateConstructorUsedError;
  int get restSeconds => throw _privateConstructorUsedError;
  bool get isCompleted => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ExerciseModelCopyWith<ExerciseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExerciseModelCopyWith<$Res> {
  factory $ExerciseModelCopyWith(
          ExerciseModel value, $Res Function(ExerciseModel) then) =
      _$ExerciseModelCopyWithImpl<$Res, ExerciseModel>;
  @useResult
  $Res call(
      {String id,
      String name,
      List<String> muscleGroups,
      String description,
      String? videoUrl,
      String? imageUrl,
      List<SetModel> sets,
      int restSeconds,
      bool isCompleted});
}

/// @nodoc
class _$ExerciseModelCopyWithImpl<$Res, $Val extends ExerciseModel>
    implements $ExerciseModelCopyWith<$Res> {
  _$ExerciseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? muscleGroups = null,
    Object? description = null,
    Object? videoUrl = freezed,
    Object? imageUrl = freezed,
    Object? sets = null,
    Object? restSeconds = null,
    Object? isCompleted = null,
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
      muscleGroups: null == muscleGroups
          ? _value.muscleGroups
          : muscleGroups // ignore: cast_nullable_to_non_nullable
              as List<String>,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      videoUrl: freezed == videoUrl
          ? _value.videoUrl
          : videoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      sets: null == sets
          ? _value.sets
          : sets // ignore: cast_nullable_to_non_nullable
              as List<SetModel>,
      restSeconds: null == restSeconds
          ? _value.restSeconds
          : restSeconds // ignore: cast_nullable_to_non_nullable
              as int,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ExerciseModelImplCopyWith<$Res>
    implements $ExerciseModelCopyWith<$Res> {
  factory _$$ExerciseModelImplCopyWith(
          _$ExerciseModelImpl value, $Res Function(_$ExerciseModelImpl) then) =
      __$$ExerciseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      List<String> muscleGroups,
      String description,
      String? videoUrl,
      String? imageUrl,
      List<SetModel> sets,
      int restSeconds,
      bool isCompleted});
}

/// @nodoc
class __$$ExerciseModelImplCopyWithImpl<$Res>
    extends _$ExerciseModelCopyWithImpl<$Res, _$ExerciseModelImpl>
    implements _$$ExerciseModelImplCopyWith<$Res> {
  __$$ExerciseModelImplCopyWithImpl(
      _$ExerciseModelImpl _value, $Res Function(_$ExerciseModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? muscleGroups = null,
    Object? description = null,
    Object? videoUrl = freezed,
    Object? imageUrl = freezed,
    Object? sets = null,
    Object? restSeconds = null,
    Object? isCompleted = null,
  }) {
    return _then(_$ExerciseModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      muscleGroups: null == muscleGroups
          ? _value._muscleGroups
          : muscleGroups // ignore: cast_nullable_to_non_nullable
              as List<String>,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      videoUrl: freezed == videoUrl
          ? _value.videoUrl
          : videoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      sets: null == sets
          ? _value._sets
          : sets // ignore: cast_nullable_to_non_nullable
              as List<SetModel>,
      restSeconds: null == restSeconds
          ? _value.restSeconds
          : restSeconds // ignore: cast_nullable_to_non_nullable
              as int,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ExerciseModelImpl implements _ExerciseModel {
  const _$ExerciseModelImpl(
      {required this.id,
      required this.name,
      final List<String> muscleGroups = const [],
      this.description = '',
      this.videoUrl,
      this.imageUrl,
      final List<SetModel> sets = const [],
      this.restSeconds = 90,
      this.isCompleted = false})
      : _muscleGroups = muscleGroups,
        _sets = sets;

  factory _$ExerciseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExerciseModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  final List<String> _muscleGroups;
  @override
  @JsonKey()
  List<String> get muscleGroups {
    if (_muscleGroups is EqualUnmodifiableListView) return _muscleGroups;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_muscleGroups);
  }

  @override
  @JsonKey()
  final String description;
  @override
  final String? videoUrl;
  @override
  final String? imageUrl;
  final List<SetModel> _sets;
  @override
  @JsonKey()
  List<SetModel> get sets {
    if (_sets is EqualUnmodifiableListView) return _sets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sets);
  }

  @override
  @JsonKey()
  final int restSeconds;
  @override
  @JsonKey()
  final bool isCompleted;

  @override
  String toString() {
    return 'ExerciseModel(id: $id, name: $name, muscleGroups: $muscleGroups, description: $description, videoUrl: $videoUrl, imageUrl: $imageUrl, sets: $sets, restSeconds: $restSeconds, isCompleted: $isCompleted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExerciseModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality()
                .equals(other._muscleGroups, _muscleGroups) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.videoUrl, videoUrl) ||
                other.videoUrl == videoUrl) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            const DeepCollectionEquality().equals(other._sets, _sets) &&
            (identical(other.restSeconds, restSeconds) ||
                other.restSeconds == restSeconds) &&
            (identical(other.isCompleted, isCompleted) ||
                other.isCompleted == isCompleted));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      const DeepCollectionEquality().hash(_muscleGroups),
      description,
      videoUrl,
      imageUrl,
      const DeepCollectionEquality().hash(_sets),
      restSeconds,
      isCompleted);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ExerciseModelImplCopyWith<_$ExerciseModelImpl> get copyWith =>
      __$$ExerciseModelImplCopyWithImpl<_$ExerciseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ExerciseModelImplToJson(
      this,
    );
  }
}

abstract class _ExerciseModel implements ExerciseModel {
  const factory _ExerciseModel(
      {required final String id,
      required final String name,
      final List<String> muscleGroups,
      final String description,
      final String? videoUrl,
      final String? imageUrl,
      final List<SetModel> sets,
      final int restSeconds,
      final bool isCompleted}) = _$ExerciseModelImpl;

  factory _ExerciseModel.fromJson(Map<String, dynamic> json) =
      _$ExerciseModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  List<String> get muscleGroups;
  @override
  String get description;
  @override
  String? get videoUrl;
  @override
  String? get imageUrl;
  @override
  List<SetModel> get sets;
  @override
  int get restSeconds;
  @override
  bool get isCompleted;
  @override
  @JsonKey(ignore: true)
  _$$ExerciseModelImplCopyWith<_$ExerciseModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SetModel _$SetModelFromJson(Map<String, dynamic> json) {
  return _SetModel.fromJson(json);
}

/// @nodoc
mixin _$SetModel {
  int get setNumber => throw _privateConstructorUsedError;
  double get weightKg => throw _privateConstructorUsedError;
  int get targetReps => throw _privateConstructorUsedError;
  int get durationSeconds => throw _privateConstructorUsedError;
  double get distanceMeters => throw _privateConstructorUsedError;
  int? get completedReps => throw _privateConstructorUsedError;
  bool get isCompleted => throw _privateConstructorUsedError;
  bool get isWarmup => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SetModelCopyWith<SetModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SetModelCopyWith<$Res> {
  factory $SetModelCopyWith(SetModel value, $Res Function(SetModel) then) =
      _$SetModelCopyWithImpl<$Res, SetModel>;
  @useResult
  $Res call(
      {int setNumber,
      double weightKg,
      int targetReps,
      int durationSeconds,
      double distanceMeters,
      int? completedReps,
      bool isCompleted,
      bool isWarmup});
}

/// @nodoc
class _$SetModelCopyWithImpl<$Res, $Val extends SetModel>
    implements $SetModelCopyWith<$Res> {
  _$SetModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? setNumber = null,
    Object? weightKg = null,
    Object? targetReps = null,
    Object? durationSeconds = null,
    Object? distanceMeters = null,
    Object? completedReps = freezed,
    Object? isCompleted = null,
    Object? isWarmup = null,
  }) {
    return _then(_value.copyWith(
      setNumber: null == setNumber
          ? _value.setNumber
          : setNumber // ignore: cast_nullable_to_non_nullable
              as int,
      weightKg: null == weightKg
          ? _value.weightKg
          : weightKg // ignore: cast_nullable_to_non_nullable
              as double,
      targetReps: null == targetReps
          ? _value.targetReps
          : targetReps // ignore: cast_nullable_to_non_nullable
              as int,
      durationSeconds: null == durationSeconds
          ? _value.durationSeconds
          : durationSeconds // ignore: cast_nullable_to_non_nullable
              as int,
      distanceMeters: null == distanceMeters
          ? _value.distanceMeters
          : distanceMeters // ignore: cast_nullable_to_non_nullable
              as double,
      completedReps: freezed == completedReps
          ? _value.completedReps
          : completedReps // ignore: cast_nullable_to_non_nullable
              as int?,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      isWarmup: null == isWarmup
          ? _value.isWarmup
          : isWarmup // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SetModelImplCopyWith<$Res>
    implements $SetModelCopyWith<$Res> {
  factory _$$SetModelImplCopyWith(
          _$SetModelImpl value, $Res Function(_$SetModelImpl) then) =
      __$$SetModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int setNumber,
      double weightKg,
      int targetReps,
      int durationSeconds,
      double distanceMeters,
      int? completedReps,
      bool isCompleted,
      bool isWarmup});
}

/// @nodoc
class __$$SetModelImplCopyWithImpl<$Res>
    extends _$SetModelCopyWithImpl<$Res, _$SetModelImpl>
    implements _$$SetModelImplCopyWith<$Res> {
  __$$SetModelImplCopyWithImpl(
      _$SetModelImpl _value, $Res Function(_$SetModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? setNumber = null,
    Object? weightKg = null,
    Object? targetReps = null,
    Object? durationSeconds = null,
    Object? distanceMeters = null,
    Object? completedReps = freezed,
    Object? isCompleted = null,
    Object? isWarmup = null,
  }) {
    return _then(_$SetModelImpl(
      setNumber: null == setNumber
          ? _value.setNumber
          : setNumber // ignore: cast_nullable_to_non_nullable
              as int,
      weightKg: null == weightKg
          ? _value.weightKg
          : weightKg // ignore: cast_nullable_to_non_nullable
              as double,
      targetReps: null == targetReps
          ? _value.targetReps
          : targetReps // ignore: cast_nullable_to_non_nullable
              as int,
      durationSeconds: null == durationSeconds
          ? _value.durationSeconds
          : durationSeconds // ignore: cast_nullable_to_non_nullable
              as int,
      distanceMeters: null == distanceMeters
          ? _value.distanceMeters
          : distanceMeters // ignore: cast_nullable_to_non_nullable
              as double,
      completedReps: freezed == completedReps
          ? _value.completedReps
          : completedReps // ignore: cast_nullable_to_non_nullable
              as int?,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      isWarmup: null == isWarmup
          ? _value.isWarmup
          : isWarmup // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SetModelImpl implements _SetModel {
  const _$SetModelImpl(
      {required this.setNumber,
      this.weightKg = 0,
      this.targetReps = 0,
      this.durationSeconds = 0,
      this.distanceMeters = 0,
      this.completedReps,
      this.isCompleted = false,
      this.isWarmup = false});

  factory _$SetModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SetModelImplFromJson(json);

  @override
  final int setNumber;
  @override
  @JsonKey()
  final double weightKg;
  @override
  @JsonKey()
  final int targetReps;
  @override
  @JsonKey()
  final int durationSeconds;
  @override
  @JsonKey()
  final double distanceMeters;
  @override
  final int? completedReps;
  @override
  @JsonKey()
  final bool isCompleted;
  @override
  @JsonKey()
  final bool isWarmup;

  @override
  String toString() {
    return 'SetModel(setNumber: $setNumber, weightKg: $weightKg, targetReps: $targetReps, durationSeconds: $durationSeconds, distanceMeters: $distanceMeters, completedReps: $completedReps, isCompleted: $isCompleted, isWarmup: $isWarmup)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SetModelImpl &&
            (identical(other.setNumber, setNumber) ||
                other.setNumber == setNumber) &&
            (identical(other.weightKg, weightKg) ||
                other.weightKg == weightKg) &&
            (identical(other.targetReps, targetReps) ||
                other.targetReps == targetReps) &&
            (identical(other.durationSeconds, durationSeconds) ||
                other.durationSeconds == durationSeconds) &&
            (identical(other.distanceMeters, distanceMeters) ||
                other.distanceMeters == distanceMeters) &&
            (identical(other.completedReps, completedReps) ||
                other.completedReps == completedReps) &&
            (identical(other.isCompleted, isCompleted) ||
                other.isCompleted == isCompleted) &&
            (identical(other.isWarmup, isWarmup) ||
                other.isWarmup == isWarmup));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, setNumber, weightKg, targetReps,
      durationSeconds, distanceMeters, completedReps, isCompleted, isWarmup);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SetModelImplCopyWith<_$SetModelImpl> get copyWith =>
      __$$SetModelImplCopyWithImpl<_$SetModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SetModelImplToJson(
      this,
    );
  }
}

abstract class _SetModel implements SetModel {
  const factory _SetModel(
      {required final int setNumber,
      final double weightKg,
      final int targetReps,
      final int durationSeconds,
      final double distanceMeters,
      final int? completedReps,
      final bool isCompleted,
      final bool isWarmup}) = _$SetModelImpl;

  factory _SetModel.fromJson(Map<String, dynamic> json) =
      _$SetModelImpl.fromJson;

  @override
  int get setNumber;
  @override
  double get weightKg;
  @override
  int get targetReps;
  @override
  int get durationSeconds;
  @override
  double get distanceMeters;
  @override
  int? get completedReps;
  @override
  bool get isCompleted;
  @override
  bool get isWarmup;
  @override
  @JsonKey(ignore: true)
  _$$SetModelImplCopyWith<_$SetModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
