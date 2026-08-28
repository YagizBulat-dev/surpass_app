import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers.dart';
import '../../../features/auth/controllers/auth_controller.dart';
import '../../../shared/models/skill_tree_model.dart';

class SkillTreeState {
  final List<SkillTreeModel> availableTrees;
  final Map<String, SkillProgressModel> progress;
  final String? selectedSkillId;
  final bool isLoading;

  const SkillTreeState({
    this.availableTrees = const [],
    this.progress = const {},
    this.selectedSkillId,
    this.isLoading = false,
  });

  SkillTreeState copyWith({
    List<SkillTreeModel>? availableTrees,
    Map<String, SkillProgressModel>? progress,
    String? selectedSkillId,
    bool? isLoading,
  }) {
    return SkillTreeState(
      availableTrees: availableTrees ?? this.availableTrees,
      progress: progress ?? this.progress,
      selectedSkillId: selectedSkillId ?? this.selectedSkillId,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  SkillTreeModel? get selectedTree {
    if (selectedSkillId == null) return null;
    try {
      return availableTrees.firstWhere((t) => t.id == selectedSkillId);
    } catch (_) {
      return null;
    }
  }

  SkillProgressModel? get selectedProgress {
    if (selectedSkillId == null) return null;
    return progress[selectedSkillId];
  }
}

class SkillTreeController extends StateNotifier<SkillTreeState> {
  final Ref _ref;

  SkillTreeController(this._ref) : super(const SkillTreeState()) {
    _load();
  }

  Future<void> _load() async {
    state = state.copyWith(isLoading: true);

    final user = _ref.read(authControllerProvider).valueOrNull;
    final trees = DefaultSkillTrees.all;
    final firestore = _ref.read(firestoreServiceProvider);

    final progress = <String, SkillProgressModel>{};
    for (final tree in trees) {
      // Try to load saved progress from Firestore
      SkillProgressModel savedProgress;
      try {
        final data = user != null
            ? await firestore.readDoc(firestore.skillProgressDoc(user.id, tree.id))
            : null;
        if (data != null) {
          savedProgress = SkillProgressModel.fromJson(data);
        } else {
          // No saved progress — use default
          savedProgress = SkillProgressModel(
            skillId: tree.id,
            skillName: tree.skillName,
            progress: tree.overallProgress,
            status: _computeStatus(tree.overallProgress),
          );
        }
      } catch (_) {
        // On error, fall back to defaults
        savedProgress = SkillProgressModel(
          skillId: tree.id,
          skillName: tree.skillName,
          progress: tree.overallProgress,
          status: _computeStatus(tree.overallProgress),
        );
      }
      progress[tree.id] = savedProgress;
    }

    state = state.copyWith(
      availableTrees: trees,
      progress: progress,
      isLoading: false,
      selectedSkillId: user?.targetSkills.isNotEmpty == true
          ? trees
              .where((t) => user!.targetSkills.contains(t.skillName))
              .firstOrNull
              ?.id
          : trees.firstOrNull?.id,
    );
  }

  SkillNodeStatus _computeStatus(double progress) {
    if (progress >= 1.0) return SkillNodeStatus.completed;
    if (progress > 0.0) return SkillNodeStatus.current;
    return SkillNodeStatus.locked;
  }

  void selectSkill(String skillId) {
    state = state.copyWith(selectedSkillId: skillId);
  }

  Future<void> updateNodeStatus(
      String skillId, String nodeId, SkillNodeStatus newStatus) async {
    final currentProgress = state.progress[skillId];
    if (currentProgress == null) return;

    final completedIds = List<String>.from(currentProgress.completedNodeIds);
    if (newStatus == SkillNodeStatus.completed && !completedIds.contains(nodeId)) {
      completedIds.add(nodeId);
    } else if (newStatus != SkillNodeStatus.completed) {
      completedIds.remove(nodeId);
    }

    final tree = state.availableTrees.firstWhere((t) => t.id == skillId);
    final totalNodes = tree.nodes.length;
    final progressPercent = totalNodes > 0 ? completedIds.length / totalNodes : 0.0;

    final updated = currentProgress.copyWith(
      completedNodeIds: completedIds,
      progress: progressPercent,
      status: _computeStatus(progressPercent),
      lastAssessedAt: DateTime.now(),
    );

    state = state.copyWith(
      progress: {...state.progress, skillId: updated},
    );

    final firestore = _ref.read(firestoreServiceProvider);
    final user = _ref.read(authControllerProvider).valueOrNull;
    if (user != null) {
      await firestore.writeDoc(
        firestore.skillProgressDoc(user.id, skillId),
        updated.toJson(),
      );
    }
  }
}

final skillTreeProvider =
    StateNotifierProvider<SkillTreeController, SkillTreeState>((ref) {
  return SkillTreeController(ref);
});

final selectedSkillTreeProvider = Provider<SkillTreeModel?>((ref) {
  final state = ref.watch(skillTreeProvider);
  return state.selectedTree;
});

final selectedSkillProgressProvider = Provider<SkillProgressModel?>((ref) {
  final state = ref.watch(skillTreeProvider);
  return state.selectedProgress;
});
