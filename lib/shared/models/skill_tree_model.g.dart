// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'skill_tree_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SkillTreeNodeModelImpl _$$SkillTreeNodeModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SkillTreeNodeModelImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      iconName: json['iconName'] as String,
      status: $enumDecode(_$SkillNodeStatusEnumMap, json['status']),
      order: (json['order'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$SkillTreeNodeModelImplToJson(
        _$SkillTreeNodeModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'iconName': instance.iconName,
      'status': _$SkillNodeStatusEnumMap[instance.status]!,
      'order': instance.order,
    };

const _$SkillNodeStatusEnumMap = {
  SkillNodeStatus.completed: 'completed',
  SkillNodeStatus.current: 'current',
  SkillNodeStatus.locked: 'locked',
  SkillNodeStatus.ultimate: 'ultimate',
};

_$SkillTreeModelImpl _$$SkillTreeModelImplFromJson(Map<String, dynamic> json) =>
    _$SkillTreeModelImpl(
      id: json['id'] as String,
      skillName: json['skillName'] as String,
      title: json['title'] as String,
      subtitle: json['subtitle'] as String,
      nodes: (json['nodes'] as List<dynamic>)
          .map((e) => SkillTreeNodeModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      overallProgress: (json['overallProgress'] as num?)?.toDouble() ?? 0.0,
      aiAdvice: json['aiAdvice'] as String?,
    );

Map<String, dynamic> _$$SkillTreeModelImplToJson(
        _$SkillTreeModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'skillName': instance.skillName,
      'title': instance.title,
      'subtitle': instance.subtitle,
      'nodes': instance.nodes,
      'overallProgress': instance.overallProgress,
      'aiAdvice': instance.aiAdvice,
    };

_$SkillProgressModelImpl _$$SkillProgressModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SkillProgressModelImpl(
      skillId: json['skillId'] as String,
      skillName: json['skillName'] as String,
      progress: (json['progress'] as num?)?.toDouble() ?? 0.0,
      status: $enumDecodeNullable(_$SkillNodeStatusEnumMap, json['status']) ??
          SkillNodeStatus.locked,
      completedNodeIds: (json['completedNodeIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      currentNodeId: json['currentNodeId'] as String?,
      lastAssessedAt: json['lastAssessedAt'] == null
          ? null
          : DateTime.parse(json['lastAssessedAt'] as String),
    );

Map<String, dynamic> _$$SkillProgressModelImplToJson(
        _$SkillProgressModelImpl instance) =>
    <String, dynamic>{
      'skillId': instance.skillId,
      'skillName': instance.skillName,
      'progress': instance.progress,
      'status': _$SkillNodeStatusEnumMap[instance.status]!,
      'completedNodeIds': instance.completedNodeIds,
      'currentNodeId': instance.currentNodeId,
      'lastAssessedAt': instance.lastAssessedAt?.toIso8601String(),
    };
