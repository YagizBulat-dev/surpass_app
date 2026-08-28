import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/typography.dart';
import '../../../core/constants/spacing.dart';
import '../../../shared/models/skill_tree_model.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/skill_tree_controller.dart';

class SkillTreeScreen extends ConsumerStatefulWidget {
  const SkillTreeScreen({super.key, this.skillId});

  final String? skillId;

  @override
  ConsumerState<SkillTreeScreen> createState() => _SkillTreeScreenState();
}

class _SkillTreeScreenState extends ConsumerState<SkillTreeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 0.8, end: 1.2).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.skillId != null) {
        ref.read(skillTreeProvider.notifier).selectSkill(widget.skillId!);
      }
    });
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final skillState = ref.watch(skillTreeProvider);
    final tree = skillState.selectedTree;
    final progress = skillState.selectedProgress;
    final l10n = AppLocalizations.of(context)!;

    if (skillState.isLoading) {
      return const Scaffold(
        backgroundColor: AppColors.background,
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (tree == null) {
      return Scaffold(
        backgroundColor: AppColors.background,
        body: Center(child: Text(l10n.noTargetSkills)),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverAppBar(
                pinned: true,
                backgroundColor: AppColors.surfaceContainerLowest,
                surfaceTintColor: Colors.transparent,
                leading: Container(
                  margin: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.surfaceContainerHighest,
                    border: Border.all(color: AppColors.primaryFixed, width: 2),
                  ),
                  child: IconButton(
                    icon: Icon(Icons.bolt, color: AppColors.primaryFixed, size: 22),
                    onPressed: () => context.pop(),
                  ),
                ),
                title: Text(
                  'SURPASS',
                  style: AppTypography.displayLargeMobile.copyWith(
                    fontSize: 28,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w900,
                    color: AppColors.primaryFixed,
                  ),
                ),
                actions: [
                  Container(
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.primaryFixed, width: 2),
                    ),
                    child: CircleAvatar(
                      radius: 18,
                      backgroundColor: AppColors.surfaceContainerHigh,
                      child: Icon(Icons.person, color: AppColors.onSurfaceVariant, size: 20),
                    ),
                  ),
                ],
                bottom: PreferredSize(
                  preferredSize: const Size.fromHeight(1),
                  child: Container(
                    height: 1,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors.primaryFixed.withOpacity(0.3),
                          AppColors.primaryFixed,
                          AppColors.primaryFixed.withOpacity(0.3),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.marginMobile),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    const SizedBox(height: AppSpacing.lg),
                    _buildHeroSection(tree, progress, l10n),
                    const SizedBox(height: AppSpacing.xl),
                    _buildSkillSelector(skillState, l10n),
                    const SizedBox(height: AppSpacing.md),
                    _buildSkillTree(tree, l10n),
                    const SizedBox(height: AppSpacing.xl),
                    _buildAiAdviceBox(tree, l10n),
                    const SizedBox(height: 120),
                  ]),
                ),
              ),
            ],
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _buildBottomActionButton(l10n),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNavBar(1),
    );
  }

  Widget _buildSkillSelector(SkillTreeState skillState, AppLocalizations l10n) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: skillState.availableTrees.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final tree = skillState.availableTrees[index];
          final isSelected = tree.id == skillState.selectedSkillId;
          return GestureDetector(
            onTap: () => ref.read(skillTreeProvider.notifier).selectSkill(tree.id),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primaryFixed : AppColors.surfaceContainer,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected ? AppColors.primaryFixed : AppColors.outlineVariant,
                ),
              ),
              child: Text(
                tree.skillName,
                style: AppTypography.labelBold.copyWith(
                  color: isSelected ? AppColors.onPrimaryFixed : AppColors.onSurfaceVariant,
                  fontSize: 12,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeroSection(SkillTreeModel tree, SkillProgressModel? progress, AppLocalizations l10n) {
    final percent = progress?.progress ?? tree.overallProgress;
    final displayPercent = (percent * 100).toInt();

    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.surfaceContainerLow,
                border: Border.all(color: AppColors.primaryFixed, width: 3),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryFixed.withOpacity(0.2),
                    blurRadius: 30,
                    spreadRadius: 5,
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 150,
              height: 150,
              child: CircularProgressIndicator(
                value: percent.clamp(0.0, 1.0),
                strokeWidth: 8,
                backgroundColor: AppColors.surfaceContainerLowest,
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryFixed),
              ),
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.fitness_center, color: AppColors.primaryFixed, size: 40),
                const SizedBox(height: 4),
                Text(
                  '$displayPercent%',
                  style: AppTypography.displayLargeMobile.copyWith(
                    fontSize: 36,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primaryFixed,
                  ),
                ),
                Text(
                  l10n.mastered,
                  style: AppTypography.labelSmall.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          tree.title,
          style: AppTypography.headlineMedium.copyWith(
            fontWeight: FontWeight.w700,
            color: AppColors.onSurface,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          tree.subtitle,
          style: AppTypography.bodyMedium.copyWith(
            color: AppColors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildSkillTree(SkillTreeModel tree, AppLocalizations l10n) {
    final sortedNodes = List<SkillTreeNodeModel>.from(tree.nodes)
      ..sort((a, b) => a.order.compareTo(b.order));

    return Column(
      children: sortedNodes.asMap().entries.map((entry) {
        final index = entry.key;
        final node = entry.value;
        final isLast = index == sortedNodes.length - 1;

        return Column(
          children: [
            _buildTreeNode(node),
            if (!isLast) _buildConnector(node.status == SkillNodeStatus.current),
          ],
        );
      }).toList(),
    );
  }

  Widget _buildConnector(bool isCurrentFocus) {
    return Container(
      height: 40,
      width: 2,
      margin: const EdgeInsets.symmetric(horizontal: 0),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.primaryFixed,
            isCurrentFocus ? AppColors.cyanAccent : AppColors.surfaceVariant,
          ],
        ),
      ),
    );
  }

  Widget _buildTreeNode(SkillTreeNodeModel node) {
    final status = node.status;
    final color = _getNodeColor(status);
    final glow = status == SkillNodeStatus.current || status == SkillNodeStatus.completed
        ? color
        : Colors.transparent;

    return Container(
      width: 280,
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: _getNodeBackground(status),
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(
          color: color,
          width: status == SkillNodeStatus.current ? 2 : 1.5,
        ),
        boxShadow: status == SkillNodeStatus.current || status == SkillNodeStatus.completed
            ? [
                BoxShadow(
                  color: glow.withOpacity(0.3),
                  blurRadius: 15,
                  spreadRadius: 2,
                ),
                if (status == SkillNodeStatus.current)
                  BoxShadow(
                    color: glow.withOpacity(0.5),
                    blurRadius: 30,
                    spreadRadius: 5,
                  ),
              ]
            : null,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: _getNodeBackground(status),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: color, width: 1.5),
            ),
            child: Icon(
              _getIconData(node.iconName),
              color: color,
              size: 24,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(
              node.title,
              style: AppTypography.bodyLarge.copyWith(
                fontWeight: FontWeight.w600,
                color: _getTextColor(status),
              ),
            ),
          ),
          if (status == SkillNodeStatus.current)
            StatusBadge(status: status, color: color),
        ],
      ),
    );
  }

  IconData _getIconData(String iconName) {
    switch (iconName) {
      case 'check_circle':
        return Icons.check_circle;
      case 'rocket_launch':
        return Icons.rocket_launch;
      case 'lock_outline':
        return Icons.lock_outline;
      case 'workspace_premium':
        return Icons.workspace_premium;
      default:
        return Icons.circle;
    }
  }

  Color _getNodeColor(SkillNodeStatus status) {
    switch (status) {
      case SkillNodeStatus.completed:
        return AppColors.primaryFixed;
      case SkillNodeStatus.current:
        return AppColors.cyanAccent;
      case SkillNodeStatus.locked:
        return AppColors.onSurfaceVariant;
      case SkillNodeStatus.ultimate:
        return AppColors.primaryFixed.withOpacity(0.4);
    }
  }

  Color _getNodeBackground(SkillNodeStatus status) {
    switch (status) {
      case SkillNodeStatus.completed:
        return AppColors.surfaceContainerHigh;
      case SkillNodeStatus.current:
        return AppColors.surfaceContainer;
      case SkillNodeStatus.locked:
        return AppColors.surfaceContainerLow;
      case SkillNodeStatus.ultimate:
        return AppColors.surfaceContainerLowest;
    }
  }

  Color _getTextColor(SkillNodeStatus status) {
    switch (status) {
      case SkillNodeStatus.locked:
        return AppColors.onSurfaceVariant.withOpacity(0.5);
      case SkillNodeStatus.ultimate:
        return AppColors.onSurface.withOpacity(0.4);
      default:
        return AppColors.onSurface;
    }
  }

  Widget _buildAiAdviceBox(SkillTreeModel tree, AppLocalizations l10n) {
    final advice = tree.aiAdvice ?? l10n.aiAdviceMuscleUp;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: AppColors.cyanAccent, width: 1.5),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.cyanAccent.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(Icons.smart_toy, color: AppColors.cyanAccent, size: 22),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.aiPerformanceCoach,
                  style: AppTypography.labelBold.copyWith(
                    color: AppColors.cyanAccent,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  advice,
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.onSurfaceVariant,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomActionButton(AppLocalizations l10n) {
    return Container(
      margin: const EdgeInsets.fromLTRB(
        AppSpacing.marginMobile,
        0,
        AppSpacing.marginMobile,
        AppSpacing.marginMobile + 20,
      ),
      child: PrimaryButton(
        label: l10n.startSkillWorkout,
        icon: Icons.fitness_center,
        onPressed: () {},
      ),
    );
  }

  Widget _buildBottomNavBar(int activeIndex) {
    final items = [
      {'icon': Icons.home_outlined, 'active': Icons.home, 'label': 'Home'},
      {'icon': Icons.fitness_center_outlined, 'active': Icons.fitness_center, 'label': 'Training'},
      {'icon': Icons.insights_outlined, 'active': Icons.insights, 'label': 'Insights'},
      {'icon': Icons.groups_outlined, 'active': Icons.groups, 'label': 'Social'},
      {'icon': Icons.person_outline, 'active': Icons.person, 'label': 'Profile'},
    ];

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        border: Border(top: BorderSide(color: AppColors.outlineVariant)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: items.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            final isActive = index == activeIndex;
            return Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {},
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: isActive
                      ? BoxDecoration(
                          color: AppColors.surfaceContainerHighest,
                          border: Border(
                            top: BorderSide(color: AppColors.primaryFixed, width: 3),
                          ),
                        )
                      : null,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isActive ? item['active'] as IconData : item['icon'] as IconData,
                        color: isActive ? AppColors.primaryFixed : AppColors.onSurfaceVariant,
                        size: 26,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item['label'] as String,
                        style: AppTypography.labelSmall.copyWith(
                          color: isActive ? AppColors.primaryFixed : AppColors.onSurfaceVariant,
                          fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.status, required this.color});

  final SkillNodeStatus status;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    String label;
    switch (status) {
      case SkillNodeStatus.completed:
        label = l10n.statusCompleted;
        break;
      case SkillNodeStatus.current:
        label = l10n.statusCurrentFocus;
        break;
      case SkillNodeStatus.locked:
        label = l10n.statusLocked;
        break;
      case SkillNodeStatus.ultimate:
        label = l10n.statusUltimateTarget;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(9999),
        border: Border.all(color: color, width: 1),
      ),
      child: Text(
        label,
        style: AppTypography.labelSmall.copyWith(
          color: color,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
