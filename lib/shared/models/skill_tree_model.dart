import 'package:freezed_annotation/freezed_annotation.dart';

part 'skill_tree_model.freezed.dart';
part 'skill_tree_model.g.dart';

enum SkillNodeStatus { completed, current, locked, ultimate }

@freezed
class SkillTreeNodeModel with _$SkillTreeNodeModel {
  const factory SkillTreeNodeModel({
    required String id,
    required String title,
    required String iconName,
    required SkillNodeStatus status,
    @Default(0) int order,
  }) = _SkillTreeNodeModel;

  factory SkillTreeNodeModel.fromJson(Map<String, dynamic> json) =>
      _$SkillTreeNodeModelFromJson(json);
}

@freezed
class SkillTreeModel with _$SkillTreeModel {
  const factory SkillTreeModel({
    required String id,
    required String skillName,
    required String title,
    required String subtitle,
    required List<SkillTreeNodeModel> nodes,
    @Default(0.0) double overallProgress,
    String? aiAdvice,
  }) = _SkillTreeModel;

  factory SkillTreeModel.fromJson(Map<String, dynamic> json) =>
      _$SkillTreeModelFromJson(json);
}

@freezed
class SkillProgressModel with _$SkillProgressModel {
  const factory SkillProgressModel({
    required String skillId,
    required String skillName,
    @Default(0.0) double progress,
    @Default(SkillNodeStatus.locked) SkillNodeStatus status,
    @Default([]) List<String> completedNodeIds,
    String? currentNodeId,
    DateTime? lastAssessedAt,
  }) = _SkillProgressModel;

  factory SkillProgressModel.fromJson(Map<String, dynamic> json) =>
      _$SkillProgressModelFromJson(json);
}

class DefaultSkillTrees {
  static final List<SkillTreeModel> all = [
    const SkillTreeModel(
      id: 'bar-muscle-up',
      skillName: 'Bar Muscle-Up',
      title: 'Bar Muscle-Up Tree',
      subtitle: 'Level 4: Advanced Gymnastics',
      overallProgress: 0.6,
      nodes: [
        SkillTreeNodeModel(
          id: 'bmu-n1',
          title: '15 High Explosive Pull-Ups',
          iconName: 'check_circle',
          status: SkillNodeStatus.completed,
          order: 0,
        ),
        SkillTreeNodeModel(
          id: 'bmu-n2',
          title: '12 Straight Bar Dips',
          iconName: 'rocket_launch',
          status: SkillNodeStatus.current,
          order: 1,
        ),
        SkillTreeNodeModel(
          id: 'bmu-n3',
          title: 'Negative Muscle-Up Transitions',
          iconName: 'lock_outline',
          status: SkillNodeStatus.locked,
          order: 2,
        ),
        SkillTreeNodeModel(
          id: 'bmu-n4',
          title: 'Strict Bar Muscle-Up',
          iconName: 'workspace_premium',
          status: SkillNodeStatus.ultimate,
          order: 3,
        ),
      ],
    ),
    const SkillTreeModel(
      id: 'handstand-push-up',
      skillName: 'Handstand Push-Up',
      title: 'Handstand Push-Up Tree',
      subtitle: 'Level 3: Inversion Strength',
      overallProgress: 0.85,
      nodes: [
        SkillTreeNodeModel(
          id: 'hsu-n1',
          title: '30s Wall Handstand Hold',
          iconName: 'check_circle',
          status: SkillNodeStatus.completed,
          order: 0,
        ),
        SkillTreeNodeModel(
          id: 'hsu-n2',
          title: '10 Pike Push-Ups',
          iconName: 'check_circle',
          status: SkillNodeStatus.completed,
          order: 1,
        ),
        SkillTreeNodeModel(
          id: 'hsu-n3',
          title: '5 Wall Handstand Push-Ups',
          iconName: 'rocket_launch',
          status: SkillNodeStatus.current,
          order: 2,
        ),
        SkillTreeNodeModel(
          id: 'hsu-n4',
          title: 'Freestanding Handstand Push-Up',
          iconName: 'workspace_premium',
          status: SkillNodeStatus.ultimate,
          order: 3,
        ),
      ],
    ),
    const SkillTreeModel(
      id: 'full-planche',
      skillName: 'Full Planche',
      title: 'Full Planche Tree',
      subtitle: 'Level 5: Elite Strength',
      overallProgress: 0.0,
      nodes: [
        SkillTreeNodeModel(
          id: 'fp-n1',
          title: '30s Frog Stand',
          iconName: 'lock_outline',
          status: SkillNodeStatus.locked,
          order: 0,
        ),
        SkillTreeNodeModel(
          id: 'fp-n2',
          title: '10 Tuck Planche Push-Ups',
          iconName: 'lock_outline',
          status: SkillNodeStatus.locked,
          order: 1,
        ),
        SkillTreeNodeModel(
          id: 'fp-n3',
          title: 'Straddle Planche Hold',
          iconName: 'lock_outline',
          status: SkillNodeStatus.locked,
          order: 2,
        ),
        SkillTreeNodeModel(
          id: 'fp-n4',
          title: 'Full Planche Hold',
          iconName: 'workspace_premium',
          status: SkillNodeStatus.ultimate,
          order: 3,
        ),
      ],
    ),
  ];

  static SkillTreeModel? findById(String id) {
    try {
      return all.firstWhere((t) => t.id == id);
    } catch (_) {
      return null;
    }
  }

  static SkillTreeModel? findByName(String name) {
    try {
      return all.firstWhere((t) => t.skillName == name);
    } catch (_) {
      return null;
    }
  }
}
