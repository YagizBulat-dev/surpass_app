// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'skill_tree_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SkillTreeNodeModel _$SkillTreeNodeModelFromJson(Map<String, dynamic> json) {
  return _SkillTreeNodeModel.fromJson(json);
}

/// @nodoc
mixin _$SkillTreeNodeModel {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get iconName => throw _privateConstructorUsedError;
  SkillNodeStatus get status => throw _privateConstructorUsedError;
  int get order => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SkillTreeNodeModelCopyWith<SkillTreeNodeModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SkillTreeNodeModelCopyWith<$Res> {
  factory $SkillTreeNodeModelCopyWith(
          SkillTreeNodeModel value, $Res Function(SkillTreeNodeModel) then) =
      _$SkillTreeNodeModelCopyWithImpl<$Res, SkillTreeNodeModel>;
  @useResult
  $Res call(
      {String id,
      String title,
      String iconName,
      SkillNodeStatus status,
      int order});
}

/// @nodoc
class _$SkillTreeNodeModelCopyWithImpl<$Res, $Val extends SkillTreeNodeModel>
    implements $SkillTreeNodeModelCopyWith<$Res> {
  _$SkillTreeNodeModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? iconName = null,
    Object? status = null,
    Object? order = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      iconName: null == iconName
          ? _value.iconName
          : iconName // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as SkillNodeStatus,
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SkillTreeNodeModelImplCopyWith<$Res>
    implements $SkillTreeNodeModelCopyWith<$Res> {
  factory _$$SkillTreeNodeModelImplCopyWith(_$SkillTreeNodeModelImpl value,
          $Res Function(_$SkillTreeNodeModelImpl) then) =
      __$$SkillTreeNodeModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      String iconName,
      SkillNodeStatus status,
      int order});
}

/// @nodoc
class __$$SkillTreeNodeModelImplCopyWithImpl<$Res>
    extends _$SkillTreeNodeModelCopyWithImpl<$Res, _$SkillTreeNodeModelImpl>
    implements _$$SkillTreeNodeModelImplCopyWith<$Res> {
  __$$SkillTreeNodeModelImplCopyWithImpl(_$SkillTreeNodeModelImpl _value,
      $Res Function(_$SkillTreeNodeModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? iconName = null,
    Object? status = null,
    Object? order = null,
  }) {
    return _then(_$SkillTreeNodeModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      iconName: null == iconName
          ? _value.iconName
          : iconName // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as SkillNodeStatus,
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SkillTreeNodeModelImpl implements _SkillTreeNodeModel {
  const _$SkillTreeNodeModelImpl(
      {required this.id,
      required this.title,
      required this.iconName,
      required this.status,
      this.order = 0});

  factory _$SkillTreeNodeModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SkillTreeNodeModelImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String iconName;
  @override
  final SkillNodeStatus status;
  @override
  @JsonKey()
  final int order;

  @override
  String toString() {
    return 'SkillTreeNodeModel(id: $id, title: $title, iconName: $iconName, status: $status, order: $order)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SkillTreeNodeModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.iconName, iconName) ||
                other.iconName == iconName) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.order, order) || other.order == order));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, title, iconName, status, order);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SkillTreeNodeModelImplCopyWith<_$SkillTreeNodeModelImpl> get copyWith =>
      __$$SkillTreeNodeModelImplCopyWithImpl<_$SkillTreeNodeModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SkillTreeNodeModelImplToJson(
      this,
    );
  }
}

abstract class _SkillTreeNodeModel implements SkillTreeNodeModel {
  const factory _SkillTreeNodeModel(
      {required final String id,
      required final String title,
      required final String iconName,
      required final SkillNodeStatus status,
      final int order}) = _$SkillTreeNodeModelImpl;

  factory _SkillTreeNodeModel.fromJson(Map<String, dynamic> json) =
      _$SkillTreeNodeModelImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get iconName;
  @override
  SkillNodeStatus get status;
  @override
  int get order;
  @override
  @JsonKey(ignore: true)
  _$$SkillTreeNodeModelImplCopyWith<_$SkillTreeNodeModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SkillTreeModel _$SkillTreeModelFromJson(Map<String, dynamic> json) {
  return _SkillTreeModel.fromJson(json);
}

/// @nodoc
mixin _$SkillTreeModel {
  String get id => throw _privateConstructorUsedError;
  String get skillName => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get subtitle => throw _privateConstructorUsedError;
  List<SkillTreeNodeModel> get nodes => throw _privateConstructorUsedError;
  double get overallProgress => throw _privateConstructorUsedError;
  String? get aiAdvice => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SkillTreeModelCopyWith<SkillTreeModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SkillTreeModelCopyWith<$Res> {
  factory $SkillTreeModelCopyWith(
          SkillTreeModel value, $Res Function(SkillTreeModel) then) =
      _$SkillTreeModelCopyWithImpl<$Res, SkillTreeModel>;
  @useResult
  $Res call(
      {String id,
      String skillName,
      String title,
      String subtitle,
      List<SkillTreeNodeModel> nodes,
      double overallProgress,
      String? aiAdvice});
}

/// @nodoc
class _$SkillTreeModelCopyWithImpl<$Res, $Val extends SkillTreeModel>
    implements $SkillTreeModelCopyWith<$Res> {
  _$SkillTreeModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? skillName = null,
    Object? title = null,
    Object? subtitle = null,
    Object? nodes = null,
    Object? overallProgress = null,
    Object? aiAdvice = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      skillName: null == skillName
          ? _value.skillName
          : skillName // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      subtitle: null == subtitle
          ? _value.subtitle
          : subtitle // ignore: cast_nullable_to_non_nullable
              as String,
      nodes: null == nodes
          ? _value.nodes
          : nodes // ignore: cast_nullable_to_non_nullable
              as List<SkillTreeNodeModel>,
      overallProgress: null == overallProgress
          ? _value.overallProgress
          : overallProgress // ignore: cast_nullable_to_non_nullable
              as double,
      aiAdvice: freezed == aiAdvice
          ? _value.aiAdvice
          : aiAdvice // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SkillTreeModelImplCopyWith<$Res>
    implements $SkillTreeModelCopyWith<$Res> {
  factory _$$SkillTreeModelImplCopyWith(_$SkillTreeModelImpl value,
          $Res Function(_$SkillTreeModelImpl) then) =
      __$$SkillTreeModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String skillName,
      String title,
      String subtitle,
      List<SkillTreeNodeModel> nodes,
      double overallProgress,
      String? aiAdvice});
}

/// @nodoc
class __$$SkillTreeModelImplCopyWithImpl<$Res>
    extends _$SkillTreeModelCopyWithImpl<$Res, _$SkillTreeModelImpl>
    implements _$$SkillTreeModelImplCopyWith<$Res> {
  __$$SkillTreeModelImplCopyWithImpl(
      _$SkillTreeModelImpl _value, $Res Function(_$SkillTreeModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? skillName = null,
    Object? title = null,
    Object? subtitle = null,
    Object? nodes = null,
    Object? overallProgress = null,
    Object? aiAdvice = freezed,
  }) {
    return _then(_$SkillTreeModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      skillName: null == skillName
          ? _value.skillName
          : skillName // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      subtitle: null == subtitle
          ? _value.subtitle
          : subtitle // ignore: cast_nullable_to_non_nullable
              as String,
      nodes: null == nodes
          ? _value._nodes
          : nodes // ignore: cast_nullable_to_non_nullable
              as List<SkillTreeNodeModel>,
      overallProgress: null == overallProgress
          ? _value.overallProgress
          : overallProgress // ignore: cast_nullable_to_non_nullable
              as double,
      aiAdvice: freezed == aiAdvice
          ? _value.aiAdvice
          : aiAdvice // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SkillTreeModelImpl implements _SkillTreeModel {
  const _$SkillTreeModelImpl(
      {required this.id,
      required this.skillName,
      required this.title,
      required this.subtitle,
      required final List<SkillTreeNodeModel> nodes,
      this.overallProgress = 0.0,
      this.aiAdvice})
      : _nodes = nodes;

  factory _$SkillTreeModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SkillTreeModelImplFromJson(json);

  @override
  final String id;
  @override
  final String skillName;
  @override
  final String title;
  @override
  final String subtitle;
  final List<SkillTreeNodeModel> _nodes;
  @override
  List<SkillTreeNodeModel> get nodes {
    if (_nodes is EqualUnmodifiableListView) return _nodes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_nodes);
  }

  @override
  @JsonKey()
  final double overallProgress;
  @override
  final String? aiAdvice;

  @override
  String toString() {
    return 'SkillTreeModel(id: $id, skillName: $skillName, title: $title, subtitle: $subtitle, nodes: $nodes, overallProgress: $overallProgress, aiAdvice: $aiAdvice)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SkillTreeModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.skillName, skillName) ||
                other.skillName == skillName) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.subtitle, subtitle) ||
                other.subtitle == subtitle) &&
            const DeepCollectionEquality().equals(other._nodes, _nodes) &&
            (identical(other.overallProgress, overallProgress) ||
                other.overallProgress == overallProgress) &&
            (identical(other.aiAdvice, aiAdvice) ||
                other.aiAdvice == aiAdvice));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, skillName, title, subtitle,
      const DeepCollectionEquality().hash(_nodes), overallProgress, aiAdvice);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SkillTreeModelImplCopyWith<_$SkillTreeModelImpl> get copyWith =>
      __$$SkillTreeModelImplCopyWithImpl<_$SkillTreeModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SkillTreeModelImplToJson(
      this,
    );
  }
}

abstract class _SkillTreeModel implements SkillTreeModel {
  const factory _SkillTreeModel(
      {required final String id,
      required final String skillName,
      required final String title,
      required final String subtitle,
      required final List<SkillTreeNodeModel> nodes,
      final double overallProgress,
      final String? aiAdvice}) = _$SkillTreeModelImpl;

  factory _SkillTreeModel.fromJson(Map<String, dynamic> json) =
      _$SkillTreeModelImpl.fromJson;

  @override
  String get id;
  @override
  String get skillName;
  @override
  String get title;
  @override
  String get subtitle;
  @override
  List<SkillTreeNodeModel> get nodes;
  @override
  double get overallProgress;
  @override
  String? get aiAdvice;
  @override
  @JsonKey(ignore: true)
  _$$SkillTreeModelImplCopyWith<_$SkillTreeModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SkillProgressModel _$SkillProgressModelFromJson(Map<String, dynamic> json) {
  return _SkillProgressModel.fromJson(json);
}

/// @nodoc
mixin _$SkillProgressModel {
  String get skillId => throw _privateConstructorUsedError;
  String get skillName => throw _privateConstructorUsedError;
  double get progress => throw _privateConstructorUsedError;
  SkillNodeStatus get status => throw _privateConstructorUsedError;
  List<String> get completedNodeIds => throw _privateConstructorUsedError;
  String? get currentNodeId => throw _privateConstructorUsedError;
  DateTime? get lastAssessedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SkillProgressModelCopyWith<SkillProgressModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SkillProgressModelCopyWith<$Res> {
  factory $SkillProgressModelCopyWith(
          SkillProgressModel value, $Res Function(SkillProgressModel) then) =
      _$SkillProgressModelCopyWithImpl<$Res, SkillProgressModel>;
  @useResult
  $Res call(
      {String skillId,
      String skillName,
      double progress,
      SkillNodeStatus status,
      List<String> completedNodeIds,
      String? currentNodeId,
      DateTime? lastAssessedAt});
}

/// @nodoc
class _$SkillProgressModelCopyWithImpl<$Res, $Val extends SkillProgressModel>
    implements $SkillProgressModelCopyWith<$Res> {
  _$SkillProgressModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? skillId = null,
    Object? skillName = null,
    Object? progress = null,
    Object? status = null,
    Object? completedNodeIds = null,
    Object? currentNodeId = freezed,
    Object? lastAssessedAt = freezed,
  }) {
    return _then(_value.copyWith(
      skillId: null == skillId
          ? _value.skillId
          : skillId // ignore: cast_nullable_to_non_nullable
              as String,
      skillName: null == skillName
          ? _value.skillName
          : skillName // ignore: cast_nullable_to_non_nullable
              as String,
      progress: null == progress
          ? _value.progress
          : progress // ignore: cast_nullable_to_non_nullable
              as double,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as SkillNodeStatus,
      completedNodeIds: null == completedNodeIds
          ? _value.completedNodeIds
          : completedNodeIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      currentNodeId: freezed == currentNodeId
          ? _value.currentNodeId
          : currentNodeId // ignore: cast_nullable_to_non_nullable
              as String?,
      lastAssessedAt: freezed == lastAssessedAt
          ? _value.lastAssessedAt
          : lastAssessedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SkillProgressModelImplCopyWith<$Res>
    implements $SkillProgressModelCopyWith<$Res> {
  factory _$$SkillProgressModelImplCopyWith(_$SkillProgressModelImpl value,
          $Res Function(_$SkillProgressModelImpl) then) =
      __$$SkillProgressModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String skillId,
      String skillName,
      double progress,
      SkillNodeStatus status,
      List<String> completedNodeIds,
      String? currentNodeId,
      DateTime? lastAssessedAt});
}

/// @nodoc
class __$$SkillProgressModelImplCopyWithImpl<$Res>
    extends _$SkillProgressModelCopyWithImpl<$Res, _$SkillProgressModelImpl>
    implements _$$SkillProgressModelImplCopyWith<$Res> {
  __$$SkillProgressModelImplCopyWithImpl(_$SkillProgressModelImpl _value,
      $Res Function(_$SkillProgressModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? skillId = null,
    Object? skillName = null,
    Object? progress = null,
    Object? status = null,
    Object? completedNodeIds = null,
    Object? currentNodeId = freezed,
    Object? lastAssessedAt = freezed,
  }) {
    return _then(_$SkillProgressModelImpl(
      skillId: null == skillId
          ? _value.skillId
          : skillId // ignore: cast_nullable_to_non_nullable
              as String,
      skillName: null == skillName
          ? _value.skillName
          : skillName // ignore: cast_nullable_to_non_nullable
              as String,
      progress: null == progress
          ? _value.progress
          : progress // ignore: cast_nullable_to_non_nullable
              as double,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as SkillNodeStatus,
      completedNodeIds: null == completedNodeIds
          ? _value._completedNodeIds
          : completedNodeIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      currentNodeId: freezed == currentNodeId
          ? _value.currentNodeId
          : currentNodeId // ignore: cast_nullable_to_non_nullable
              as String?,
      lastAssessedAt: freezed == lastAssessedAt
          ? _value.lastAssessedAt
          : lastAssessedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SkillProgressModelImpl implements _SkillProgressModel {
  const _$SkillProgressModelImpl(
      {required this.skillId,
      required this.skillName,
      this.progress = 0.0,
      this.status = SkillNodeStatus.locked,
      final List<String> completedNodeIds = const [],
      this.currentNodeId,
      this.lastAssessedAt})
      : _completedNodeIds = completedNodeIds;

  factory _$SkillProgressModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SkillProgressModelImplFromJson(json);

  @override
  final String skillId;
  @override
  final String skillName;
  @override
  @JsonKey()
  final double progress;
  @override
  @JsonKey()
  final SkillNodeStatus status;
  final List<String> _completedNodeIds;
  @override
  @JsonKey()
  List<String> get completedNodeIds {
    if (_completedNodeIds is EqualUnmodifiableListView)
      return _completedNodeIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_completedNodeIds);
  }

  @override
  final String? currentNodeId;
  @override
  final DateTime? lastAssessedAt;

  @override
  String toString() {
    return 'SkillProgressModel(skillId: $skillId, skillName: $skillName, progress: $progress, status: $status, completedNodeIds: $completedNodeIds, currentNodeId: $currentNodeId, lastAssessedAt: $lastAssessedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SkillProgressModelImpl &&
            (identical(other.skillId, skillId) || other.skillId == skillId) &&
            (identical(other.skillName, skillName) ||
                other.skillName == skillName) &&
            (identical(other.progress, progress) ||
                other.progress == progress) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality()
                .equals(other._completedNodeIds, _completedNodeIds) &&
            (identical(other.currentNodeId, currentNodeId) ||
                other.currentNodeId == currentNodeId) &&
            (identical(other.lastAssessedAt, lastAssessedAt) ||
                other.lastAssessedAt == lastAssessedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      skillId,
      skillName,
      progress,
      status,
      const DeepCollectionEquality().hash(_completedNodeIds),
      currentNodeId,
      lastAssessedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SkillProgressModelImplCopyWith<_$SkillProgressModelImpl> get copyWith =>
      __$$SkillProgressModelImplCopyWithImpl<_$SkillProgressModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SkillProgressModelImplToJson(
      this,
    );
  }
}

abstract class _SkillProgressModel implements SkillProgressModel {
  const factory _SkillProgressModel(
      {required final String skillId,
      required final String skillName,
      final double progress,
      final SkillNodeStatus status,
      final List<String> completedNodeIds,
      final String? currentNodeId,
      final DateTime? lastAssessedAt}) = _$SkillProgressModelImpl;

  factory _SkillProgressModel.fromJson(Map<String, dynamic> json) =
      _$SkillProgressModelImpl.fromJson;

  @override
  String get skillId;
  @override
  String get skillName;
  @override
  double get progress;
  @override
  SkillNodeStatus get status;
  @override
  List<String> get completedNodeIds;
  @override
  String? get currentNodeId;
  @override
  DateTime? get lastAssessedAt;
  @override
  @JsonKey(ignore: true)
  _$$SkillProgressModelImplCopyWith<_$SkillProgressModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
