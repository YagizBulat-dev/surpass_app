// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserModel _$UserModelFromJson(Map<String, dynamic> json) {
  return _UserModel.fromJson(json);
}

/// @nodoc
mixin _$UserModel {
  String get id => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get username => throw _privateConstructorUsedError;
  String get displayName => throw _privateConstructorUsedError;
  String? get avatarUrl => throw _privateConstructorUsedError;
  BiometricModel get biometrics => throw _privateConstructorUsedError;
  TrainingProfileModel get trainingProfile =>
      throw _privateConstructorUsedError;
  List<String> get targetSkills => throw _privateConstructorUsedError;
  List<String> get supplements => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  int get streakDays => throw _privateConstructorUsedError;
  int get level => throw _privateConstructorUsedError;
  int get totalWorkouts => throw _privateConstructorUsedError;
  int get aiChatCount => throw _privateConstructorUsedError;
  List<AchievementModel> get achievements => throw _privateConstructorUsedError;
  bool get isProfileCompleted => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserModelCopyWith<UserModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserModelCopyWith<$Res> {
  factory $UserModelCopyWith(UserModel value, $Res Function(UserModel) then) =
      _$UserModelCopyWithImpl<$Res, UserModel>;
  @useResult
  $Res call(
      {String id,
      String email,
      String username,
      String displayName,
      String? avatarUrl,
      BiometricModel biometrics,
      TrainingProfileModel trainingProfile,
      List<String> targetSkills,
      List<String> supplements,
      DateTime createdAt,
      int streakDays,
      int level,
      int totalWorkouts,
      int aiChatCount,
      List<AchievementModel> achievements,
      bool isProfileCompleted});

  $BiometricModelCopyWith<$Res> get biometrics;
  $TrainingProfileModelCopyWith<$Res> get trainingProfile;
}

/// @nodoc
class _$UserModelCopyWithImpl<$Res, $Val extends UserModel>
    implements $UserModelCopyWith<$Res> {
  _$UserModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? email = null,
    Object? username = null,
    Object? displayName = null,
    Object? avatarUrl = freezed,
    Object? biometrics = null,
    Object? trainingProfile = null,
    Object? targetSkills = null,
    Object? supplements = null,
    Object? createdAt = null,
    Object? streakDays = null,
    Object? level = null,
    Object? totalWorkouts = null,
    Object? aiChatCount = null,
    Object? achievements = null,
    Object? isProfileCompleted = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      displayName: null == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String,
      avatarUrl: freezed == avatarUrl
          ? _value.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      biometrics: null == biometrics
          ? _value.biometrics
          : biometrics // ignore: cast_nullable_to_non_nullable
              as BiometricModel,
      trainingProfile: null == trainingProfile
          ? _value.trainingProfile
          : trainingProfile // ignore: cast_nullable_to_non_nullable
              as TrainingProfileModel,
      targetSkills: null == targetSkills
          ? _value.targetSkills
          : targetSkills // ignore: cast_nullable_to_non_nullable
              as List<String>,
      supplements: null == supplements
          ? _value.supplements
          : supplements // ignore: cast_nullable_to_non_nullable
              as List<String>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      streakDays: null == streakDays
          ? _value.streakDays
          : streakDays // ignore: cast_nullable_to_non_nullable
              as int,
      level: null == level
          ? _value.level
          : level // ignore: cast_nullable_to_non_nullable
              as int,
      totalWorkouts: null == totalWorkouts
          ? _value.totalWorkouts
          : totalWorkouts // ignore: cast_nullable_to_non_nullable
              as int,
      aiChatCount: null == aiChatCount
          ? _value.aiChatCount
          : aiChatCount // ignore: cast_nullable_to_non_nullable
              as int,
      achievements: null == achievements
          ? _value.achievements
          : achievements // ignore: cast_nullable_to_non_nullable
              as List<AchievementModel>,
      isProfileCompleted: null == isProfileCompleted
          ? _value.isProfileCompleted
          : isProfileCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $BiometricModelCopyWith<$Res> get biometrics {
    return $BiometricModelCopyWith<$Res>(_value.biometrics, (value) {
      return _then(_value.copyWith(biometrics: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $TrainingProfileModelCopyWith<$Res> get trainingProfile {
    return $TrainingProfileModelCopyWith<$Res>(_value.trainingProfile, (value) {
      return _then(_value.copyWith(trainingProfile: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UserModelImplCopyWith<$Res>
    implements $UserModelCopyWith<$Res> {
  factory _$$UserModelImplCopyWith(
          _$UserModelImpl value, $Res Function(_$UserModelImpl) then) =
      __$$UserModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String email,
      String username,
      String displayName,
      String? avatarUrl,
      BiometricModel biometrics,
      TrainingProfileModel trainingProfile,
      List<String> targetSkills,
      List<String> supplements,
      DateTime createdAt,
      int streakDays,
      int level,
      int totalWorkouts,
      int aiChatCount,
      List<AchievementModel> achievements,
      bool isProfileCompleted});

  @override
  $BiometricModelCopyWith<$Res> get biometrics;
  @override
  $TrainingProfileModelCopyWith<$Res> get trainingProfile;
}

/// @nodoc
class __$$UserModelImplCopyWithImpl<$Res>
    extends _$UserModelCopyWithImpl<$Res, _$UserModelImpl>
    implements _$$UserModelImplCopyWith<$Res> {
  __$$UserModelImplCopyWithImpl(
      _$UserModelImpl _value, $Res Function(_$UserModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? email = null,
    Object? username = null,
    Object? displayName = null,
    Object? avatarUrl = freezed,
    Object? biometrics = null,
    Object? trainingProfile = null,
    Object? targetSkills = null,
    Object? supplements = null,
    Object? createdAt = null,
    Object? streakDays = null,
    Object? level = null,
    Object? totalWorkouts = null,
    Object? aiChatCount = null,
    Object? achievements = null,
    Object? isProfileCompleted = null,
  }) {
    return _then(_$UserModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      displayName: null == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String,
      avatarUrl: freezed == avatarUrl
          ? _value.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      biometrics: null == biometrics
          ? _value.biometrics
          : biometrics // ignore: cast_nullable_to_non_nullable
              as BiometricModel,
      trainingProfile: null == trainingProfile
          ? _value.trainingProfile
          : trainingProfile // ignore: cast_nullable_to_non_nullable
              as TrainingProfileModel,
      targetSkills: null == targetSkills
          ? _value._targetSkills
          : targetSkills // ignore: cast_nullable_to_non_nullable
              as List<String>,
      supplements: null == supplements
          ? _value._supplements
          : supplements // ignore: cast_nullable_to_non_nullable
              as List<String>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      streakDays: null == streakDays
          ? _value.streakDays
          : streakDays // ignore: cast_nullable_to_non_nullable
              as int,
      level: null == level
          ? _value.level
          : level // ignore: cast_nullable_to_non_nullable
              as int,
      totalWorkouts: null == totalWorkouts
          ? _value.totalWorkouts
          : totalWorkouts // ignore: cast_nullable_to_non_nullable
              as int,
      aiChatCount: null == aiChatCount
          ? _value.aiChatCount
          : aiChatCount // ignore: cast_nullable_to_non_nullable
              as int,
      achievements: null == achievements
          ? _value._achievements
          : achievements // ignore: cast_nullable_to_non_nullable
              as List<AchievementModel>,
      isProfileCompleted: null == isProfileCompleted
          ? _value.isProfileCompleted
          : isProfileCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserModelImpl implements _UserModel {
  const _$UserModelImpl(
      {required this.id,
      required this.email,
      required this.username,
      required this.displayName,
      this.avatarUrl,
      required this.biometrics,
      required this.trainingProfile,
      final List<String> targetSkills = const [],
      final List<String> supplements = const [],
      required this.createdAt,
      this.streakDays = 0,
      this.level = 1,
      this.totalWorkouts = 0,
      this.aiChatCount = 0,
      final List<AchievementModel> achievements = const [],
      this.isProfileCompleted = false})
      : _targetSkills = targetSkills,
        _supplements = supplements,
        _achievements = achievements;

  factory _$UserModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserModelImplFromJson(json);

  @override
  final String id;
  @override
  final String email;
  @override
  final String username;
  @override
  final String displayName;
  @override
  final String? avatarUrl;
  @override
  final BiometricModel biometrics;
  @override
  final TrainingProfileModel trainingProfile;
  final List<String> _targetSkills;
  @override
  @JsonKey()
  List<String> get targetSkills {
    if (_targetSkills is EqualUnmodifiableListView) return _targetSkills;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_targetSkills);
  }

  final List<String> _supplements;
  @override
  @JsonKey()
  List<String> get supplements {
    if (_supplements is EqualUnmodifiableListView) return _supplements;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_supplements);
  }

  @override
  final DateTime createdAt;
  @override
  @JsonKey()
  final int streakDays;
  @override
  @JsonKey()
  final int level;
  @override
  @JsonKey()
  final int totalWorkouts;
  @override
  @JsonKey()
  final int aiChatCount;
  final List<AchievementModel> _achievements;
  @override
  @JsonKey()
  List<AchievementModel> get achievements {
    if (_achievements is EqualUnmodifiableListView) return _achievements;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_achievements);
  }

  @override
  @JsonKey()
  final bool isProfileCompleted;

  @override
  String toString() {
    return 'UserModel(id: $id, email: $email, username: $username, displayName: $displayName, avatarUrl: $avatarUrl, biometrics: $biometrics, trainingProfile: $trainingProfile, targetSkills: $targetSkills, supplements: $supplements, createdAt: $createdAt, streakDays: $streakDays, level: $level, totalWorkouts: $totalWorkouts, aiChatCount: $aiChatCount, achievements: $achievements, isProfileCompleted: $isProfileCompleted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl) &&
            (identical(other.biometrics, biometrics) ||
                other.biometrics == biometrics) &&
            (identical(other.trainingProfile, trainingProfile) ||
                other.trainingProfile == trainingProfile) &&
            const DeepCollectionEquality()
                .equals(other._targetSkills, _targetSkills) &&
            const DeepCollectionEquality()
                .equals(other._supplements, _supplements) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.streakDays, streakDays) ||
                other.streakDays == streakDays) &&
            (identical(other.level, level) || other.level == level) &&
            (identical(other.totalWorkouts, totalWorkouts) ||
                other.totalWorkouts == totalWorkouts) &&
            (identical(other.aiChatCount, aiChatCount) ||
                other.aiChatCount == aiChatCount) &&
            const DeepCollectionEquality()
                .equals(other._achievements, _achievements) &&
            (identical(other.isProfileCompleted, isProfileCompleted) ||
                other.isProfileCompleted == isProfileCompleted));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      email,
      username,
      displayName,
      avatarUrl,
      biometrics,
      trainingProfile,
      const DeepCollectionEquality().hash(_targetSkills),
      const DeepCollectionEquality().hash(_supplements),
      createdAt,
      streakDays,
      level,
      totalWorkouts,
      aiChatCount,
      const DeepCollectionEquality().hash(_achievements),
      isProfileCompleted);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserModelImplCopyWith<_$UserModelImpl> get copyWith =>
      __$$UserModelImplCopyWithImpl<_$UserModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserModelImplToJson(
      this,
    );
  }
}

abstract class _UserModel implements UserModel {
  const factory _UserModel(
      {required final String id,
      required final String email,
      required final String username,
      required final String displayName,
      final String? avatarUrl,
      required final BiometricModel biometrics,
      required final TrainingProfileModel trainingProfile,
      final List<String> targetSkills,
      final List<String> supplements,
      required final DateTime createdAt,
      final int streakDays,
      final int level,
      final int totalWorkouts,
      final int aiChatCount,
      final List<AchievementModel> achievements,
      final bool isProfileCompleted}) = _$UserModelImpl;

  factory _UserModel.fromJson(Map<String, dynamic> json) =
      _$UserModelImpl.fromJson;

  @override
  String get id;
  @override
  String get email;
  @override
  String get username;
  @override
  String get displayName;
  @override
  String? get avatarUrl;
  @override
  BiometricModel get biometrics;
  @override
  TrainingProfileModel get trainingProfile;
  @override
  List<String> get targetSkills;
  @override
  List<String> get supplements;
  @override
  DateTime get createdAt;
  @override
  int get streakDays;
  @override
  int get level;
  @override
  int get totalWorkouts;
  @override
  int get aiChatCount;
  @override
  List<AchievementModel> get achievements;
  @override
  bool get isProfileCompleted;
  @override
  @JsonKey(ignore: true)
  _$$UserModelImplCopyWith<_$UserModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BiometricModel _$BiometricModelFromJson(Map<String, dynamic> json) {
  return _BiometricModel.fromJson(json);
}

/// @nodoc
mixin _$BiometricModel {
  double get heightCm => throw _privateConstructorUsedError;
  double get weightKg => throw _privateConstructorUsedError;
  int get age => throw _privateConstructorUsedError;
  Gender get gender => throw _privateConstructorUsedError;
  double? get bodyFatPercentage => throw _privateConstructorUsedError;
  double? get muscleMassKg => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BiometricModelCopyWith<BiometricModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BiometricModelCopyWith<$Res> {
  factory $BiometricModelCopyWith(
          BiometricModel value, $Res Function(BiometricModel) then) =
      _$BiometricModelCopyWithImpl<$Res, BiometricModel>;
  @useResult
  $Res call(
      {double heightCm,
      double weightKg,
      int age,
      Gender gender,
      double? bodyFatPercentage,
      double? muscleMassKg});
}

/// @nodoc
class _$BiometricModelCopyWithImpl<$Res, $Val extends BiometricModel>
    implements $BiometricModelCopyWith<$Res> {
  _$BiometricModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? heightCm = null,
    Object? weightKg = null,
    Object? age = null,
    Object? gender = null,
    Object? bodyFatPercentage = freezed,
    Object? muscleMassKg = freezed,
  }) {
    return _then(_value.copyWith(
      heightCm: null == heightCm
          ? _value.heightCm
          : heightCm // ignore: cast_nullable_to_non_nullable
              as double,
      weightKg: null == weightKg
          ? _value.weightKg
          : weightKg // ignore: cast_nullable_to_non_nullable
              as double,
      age: null == age
          ? _value.age
          : age // ignore: cast_nullable_to_non_nullable
              as int,
      gender: null == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as Gender,
      bodyFatPercentage: freezed == bodyFatPercentage
          ? _value.bodyFatPercentage
          : bodyFatPercentage // ignore: cast_nullable_to_non_nullable
              as double?,
      muscleMassKg: freezed == muscleMassKg
          ? _value.muscleMassKg
          : muscleMassKg // ignore: cast_nullable_to_non_nullable
              as double?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BiometricModelImplCopyWith<$Res>
    implements $BiometricModelCopyWith<$Res> {
  factory _$$BiometricModelImplCopyWith(_$BiometricModelImpl value,
          $Res Function(_$BiometricModelImpl) then) =
      __$$BiometricModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double heightCm,
      double weightKg,
      int age,
      Gender gender,
      double? bodyFatPercentage,
      double? muscleMassKg});
}

/// @nodoc
class __$$BiometricModelImplCopyWithImpl<$Res>
    extends _$BiometricModelCopyWithImpl<$Res, _$BiometricModelImpl>
    implements _$$BiometricModelImplCopyWith<$Res> {
  __$$BiometricModelImplCopyWithImpl(
      _$BiometricModelImpl _value, $Res Function(_$BiometricModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? heightCm = null,
    Object? weightKg = null,
    Object? age = null,
    Object? gender = null,
    Object? bodyFatPercentage = freezed,
    Object? muscleMassKg = freezed,
  }) {
    return _then(_$BiometricModelImpl(
      heightCm: null == heightCm
          ? _value.heightCm
          : heightCm // ignore: cast_nullable_to_non_nullable
              as double,
      weightKg: null == weightKg
          ? _value.weightKg
          : weightKg // ignore: cast_nullable_to_non_nullable
              as double,
      age: null == age
          ? _value.age
          : age // ignore: cast_nullable_to_non_nullable
              as int,
      gender: null == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as Gender,
      bodyFatPercentage: freezed == bodyFatPercentage
          ? _value.bodyFatPercentage
          : bodyFatPercentage // ignore: cast_nullable_to_non_nullable
              as double?,
      muscleMassKg: freezed == muscleMassKg
          ? _value.muscleMassKg
          : muscleMassKg // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BiometricModelImpl implements _BiometricModel {
  const _$BiometricModelImpl(
      {required this.heightCm,
      required this.weightKg,
      required this.age,
      required this.gender,
      this.bodyFatPercentage,
      this.muscleMassKg});

  factory _$BiometricModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$BiometricModelImplFromJson(json);

  @override
  final double heightCm;
  @override
  final double weightKg;
  @override
  final int age;
  @override
  final Gender gender;
  @override
  final double? bodyFatPercentage;
  @override
  final double? muscleMassKg;

  @override
  String toString() {
    return 'BiometricModel(heightCm: $heightCm, weightKg: $weightKg, age: $age, gender: $gender, bodyFatPercentage: $bodyFatPercentage, muscleMassKg: $muscleMassKg)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BiometricModelImpl &&
            (identical(other.heightCm, heightCm) ||
                other.heightCm == heightCm) &&
            (identical(other.weightKg, weightKg) ||
                other.weightKg == weightKg) &&
            (identical(other.age, age) || other.age == age) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.bodyFatPercentage, bodyFatPercentage) ||
                other.bodyFatPercentage == bodyFatPercentage) &&
            (identical(other.muscleMassKg, muscleMassKg) ||
                other.muscleMassKg == muscleMassKg));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, heightCm, weightKg, age, gender,
      bodyFatPercentage, muscleMassKg);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BiometricModelImplCopyWith<_$BiometricModelImpl> get copyWith =>
      __$$BiometricModelImplCopyWithImpl<_$BiometricModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BiometricModelImplToJson(
      this,
    );
  }
}

abstract class _BiometricModel implements BiometricModel {
  const factory _BiometricModel(
      {required final double heightCm,
      required final double weightKg,
      required final int age,
      required final Gender gender,
      final double? bodyFatPercentage,
      final double? muscleMassKg}) = _$BiometricModelImpl;

  factory _BiometricModel.fromJson(Map<String, dynamic> json) =
      _$BiometricModelImpl.fromJson;

  @override
  double get heightCm;
  @override
  double get weightKg;
  @override
  int get age;
  @override
  Gender get gender;
  @override
  double? get bodyFatPercentage;
  @override
  double? get muscleMassKg;
  @override
  @JsonKey(ignore: true)
  _$$BiometricModelImplCopyWith<_$BiometricModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TrainingProfileModel _$TrainingProfileModelFromJson(Map<String, dynamic> json) {
  return _TrainingProfileModel.fromJson(json);
}

/// @nodoc
mixin _$TrainingProfileModel {
  TrainingFocus get focus => throw _privateConstructorUsedError;
  int get experienceYears => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TrainingProfileModelCopyWith<TrainingProfileModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TrainingProfileModelCopyWith<$Res> {
  factory $TrainingProfileModelCopyWith(TrainingProfileModel value,
          $Res Function(TrainingProfileModel) then) =
      _$TrainingProfileModelCopyWithImpl<$Res, TrainingProfileModel>;
  @useResult
  $Res call({TrainingFocus focus, int experienceYears});
}

/// @nodoc
class _$TrainingProfileModelCopyWithImpl<$Res,
        $Val extends TrainingProfileModel>
    implements $TrainingProfileModelCopyWith<$Res> {
  _$TrainingProfileModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? focus = null,
    Object? experienceYears = null,
  }) {
    return _then(_value.copyWith(
      focus: null == focus
          ? _value.focus
          : focus // ignore: cast_nullable_to_non_nullable
              as TrainingFocus,
      experienceYears: null == experienceYears
          ? _value.experienceYears
          : experienceYears // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TrainingProfileModelImplCopyWith<$Res>
    implements $TrainingProfileModelCopyWith<$Res> {
  factory _$$TrainingProfileModelImplCopyWith(_$TrainingProfileModelImpl value,
          $Res Function(_$TrainingProfileModelImpl) then) =
      __$$TrainingProfileModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({TrainingFocus focus, int experienceYears});
}

/// @nodoc
class __$$TrainingProfileModelImplCopyWithImpl<$Res>
    extends _$TrainingProfileModelCopyWithImpl<$Res, _$TrainingProfileModelImpl>
    implements _$$TrainingProfileModelImplCopyWith<$Res> {
  __$$TrainingProfileModelImplCopyWithImpl(_$TrainingProfileModelImpl _value,
      $Res Function(_$TrainingProfileModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? focus = null,
    Object? experienceYears = null,
  }) {
    return _then(_$TrainingProfileModelImpl(
      focus: null == focus
          ? _value.focus
          : focus // ignore: cast_nullable_to_non_nullable
              as TrainingFocus,
      experienceYears: null == experienceYears
          ? _value.experienceYears
          : experienceYears // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TrainingProfileModelImpl implements _TrainingProfileModel {
  const _$TrainingProfileModelImpl(
      {required this.focus, required this.experienceYears});

  factory _$TrainingProfileModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TrainingProfileModelImplFromJson(json);

  @override
  final TrainingFocus focus;
  @override
  final int experienceYears;

  @override
  String toString() {
    return 'TrainingProfileModel(focus: $focus, experienceYears: $experienceYears)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TrainingProfileModelImpl &&
            (identical(other.focus, focus) || other.focus == focus) &&
            (identical(other.experienceYears, experienceYears) ||
                other.experienceYears == experienceYears));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, focus, experienceYears);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TrainingProfileModelImplCopyWith<_$TrainingProfileModelImpl>
      get copyWith =>
          __$$TrainingProfileModelImplCopyWithImpl<_$TrainingProfileModelImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TrainingProfileModelImplToJson(
      this,
    );
  }
}

abstract class _TrainingProfileModel implements TrainingProfileModel {
  const factory _TrainingProfileModel(
      {required final TrainingFocus focus,
      required final int experienceYears}) = _$TrainingProfileModelImpl;

  factory _TrainingProfileModel.fromJson(Map<String, dynamic> json) =
      _$TrainingProfileModelImpl.fromJson;

  @override
  TrainingFocus get focus;
  @override
  int get experienceYears;
  @override
  @JsonKey(ignore: true)
  _$$TrainingProfileModelImplCopyWith<_$TrainingProfileModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
