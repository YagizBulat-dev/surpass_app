import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/typography.dart';
import '../../../core/constants/spacing.dart';
import '../../../shared/models/workout_model.dart';
import '../../../shared/models/workout_template.dart';
import '../../../shared/models/user_model.dart';
import '../../../features/auth/controllers/auth_controller.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/workout_controller.dart';
import '../data/exercise_library.dart';

const _uuid = Uuid();

class AddWorkoutScreen extends ConsumerStatefulWidget {
  const AddWorkoutScreen({super.key});

  @override
  ConsumerState<AddWorkoutScreen> createState() => _AddWorkoutScreenState();
}

class _ExerciseEntry {
  final TextEditingController setsController;
  final TextEditingController repsController;
  final TextEditingController weightController;
  final TextEditingController secondaryController;
  final ExerciseType type;
  List<String> muscleGroupKeys;

  _ExerciseEntry({
    required int defaultSets,
    required int defaultReps,
    required this.type,
    this.muscleGroupKeys = const [],
  })  : setsController = TextEditingController(text: defaultSets.toString()),
        repsController = TextEditingController(text: defaultReps.toString()),
        weightController = TextEditingController(text: '0'),
        secondaryController = TextEditingController(text: defaultReps.toString());

  void dispose() {
    setsController.dispose();
    repsController.dispose();
    weightController.dispose();
    secondaryController.dispose();
  }
}

class _AddWorkoutScreenState extends ConsumerState<AddWorkoutScreen> {
  final _searchController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final Map<String, _ExerciseEntry> _selectedExercises = {};
  String _searchQuery = '';
  String? _expandedExercise;
  final List<int> _routineDays = [];

  bool get _isCalisthenics => _getUserFocus() == TrainingFocus.calisthenics;
  String get _weightLabel => _isCalisthenics ? 'RPE' : 'Kg';

  List<ExerciseLibraryItem> get _filteredLibrary {
    final userFocus = _getUserFocus();
    final locale = Localizations.localeOf(context);
    return searchExercises(_searchQuery, locale, userFocus);
  }

  @override
  void dispose() {
    _searchController.dispose();
    for (final e in _selectedExercises.values) {
      e.dispose();
    }
    super.dispose();
  }

  void _toggleExercise(ExerciseLibraryItem item) {
    setState(() {
      if (_selectedExercises.containsKey(item.nameKey)) {
        _selectedExercises[item.nameKey]!.dispose();
        _selectedExercises.remove(item.nameKey);
        if (_expandedExercise == item.nameKey) {
          _expandedExercise = null;
        }
      } else {
        _selectedExercises[item.nameKey] = _ExerciseEntry(
          defaultSets: item.defaultSets,
          defaultReps: item.defaultReps,
          type: item.type,
          muscleGroupKeys: List.from(item.muscleGroupKeys),
        );
      }
    });
  }

  void _expandExercise(String nameKey) {
    setState(() {
      _expandedExercise = _expandedExercise == nameKey ? null : nameKey;
    });
  }

  TrainingFocus? _getUserFocus() {
    final user = ref.read(authControllerProvider).valueOrNull;
    return user?.trainingProfile.focus;
  }

  Difficulty _inferDifficulty() {
    final user = ref.read(authControllerProvider).valueOrNull;
    final years = user?.trainingProfile.experienceYears ?? 0;
    if (years < 2) return Difficulty.beginner;
    if (years <= 5) return Difficulty.intermediate;
    return Difficulty.advanced;
  }

  Future<void> _saveWorkout() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedExercises.isEmpty) return;

    final locale = Localizations.localeOf(context);
    final exercises = <ExerciseModel>[];
    int i = 0;
    for (final entry in _selectedExercises.entries) {
      final item = exerciseLibrary.firstWhere((e) => e.nameKey == entry.key);
      final e = entry.value;

      final setsCount = int.tryParse(e.setsController.text) ?? 3;
      final reps = int.tryParse(e.repsController.text) ?? 10;
      final weight = double.tryParse(e.weightController.text) ?? 0;
      final secondary = double.tryParse(e.secondaryController.text) ?? 0;

      final sets = List.generate(
        setsCount,
        (j) => SetModel(
          setNumber: j + 1,
          weightKg: e.type == ExerciseType.strength ? weight : 0,
          targetReps: e.type == ExerciseType.strength ? reps : 0,
          durationSeconds: e.type == ExerciseType.duration ? secondary.toInt() : 0,
          distanceMeters: e.type == ExerciseType.distance ? secondary : 0,
        ),
      );

      exercises.add(ExerciseModel(
        id: 'custom_${DateTime.now().millisecondsSinceEpoch}_$i',
        name: item.localizedName(locale),
        muscleGroups: item.localizedMuscleGroups(locale),
        sets: sets,
      ));
      i++;
    }

    final now = DateTime.now();
    final totalSets = exercises.fold<int>(0, (sum, e) => sum + e.sets.length);
    final estimatedMinutes = (totalSets * 2.5).ceil() + (exercises.length * 3);
    final estimatedCalories = (estimatedMinutes * 7).clamp(100, 800);

    final workout = WorkoutModel(
      id: 'custom_${DateTime.now().millisecondsSinceEpoch}',
      name: AppLocalizations.of(context)!.workoutDateLabel(now.month, now.day),
      focus: AppLocalizations.of(context)!.custom,
      estimatedDurationMinutes: estimatedMinutes,
      estimatedCalorieBurn: estimatedCalories,
      difficulty: _inferDifficulty(),
      scheduledDate: now,
      exercises: exercises,
    );

    ref.read(workoutControllerProvider.notifier).addWorkout(workout);

    if (_routineDays.isNotEmpty) {
      await ref.read(workoutControllerProvider.notifier).addRoutineWorkouts(
        baseWorkout: workout,
        selectedDays: _routineDays,
      );
    }

    if (mounted) context.pop();
  }

  void _saveTemplate() {
    if (_selectedExercises.isEmpty) return;

    final nameController = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surfaceContainerLow,
        title: Text(
          AppLocalizations.of(context)!.saveTemplate,
          style: AppTypography.headlineSmall.copyWith(fontSize: 16),
        ),
        content: TextField(
          controller: nameController,
          autofocus: true,
          style: AppTypography.bodyMedium.copyWith(fontSize: 14),
          decoration: InputDecoration(
            hintText: AppLocalizations.of(context)!.templateNameHint,
            hintStyle: AppTypography.labelSmall.copyWith(
              color: AppColors.onSurfaceVariant.withOpacity(0.5),
            ),
            filled: true,
            fillColor: AppColors.surfaceContainerHighest,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(
                horizontal: 12, vertical: 10),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              AppLocalizations.of(context)!.cancel,
              style: AppTypography.labelBold.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              final name = nameController.text.trim();
              if (name.isEmpty) return;

              final template = WorkoutTemplate(
                id: _uuid.v4(),
                name: name,
                exercises: _selectedExercises.entries.map((e) {
                  return WorkoutTemplateExercise(
                    nameKey: e.key,
                    sets: int.tryParse(e.value.setsController.text) ?? 3,
                    reps: int.tryParse(e.value.repsController.text) ?? 10,
                    weightOrRpe: double.tryParse(e.value.weightController.text) ?? 0,
                  );
                }).toList(),
              );

              ref.read(workoutControllerProvider.notifier).saveTemplate(template);
              Navigator.pop(ctx);

              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(AppLocalizations.of(context)!.templateSaved),
                    backgroundColor: AppColors.primaryFixed,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                );
              }
            },
            child: Text(
              AppLocalizations.of(context)!.saveChanges,
              style: AppTypography.labelBold.copyWith(
                color: AppColors.primaryFixed,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _loadTemplate() {
    final templates = ref.read(workoutControllerProvider).savedTemplates;

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surfaceContainerLow,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.outlineVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              AppLocalizations.of(context)!.loadTemplate,
              style: AppTypography.headlineSmall.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 16),
            if (templates.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Text(
                  AppLocalizations.of(context)!.noTemplates,
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              )
            else
              ...templates.map((template) => ListTile(
                leading: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.primaryFixed.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.fitness_center,
                      color: AppColors.primaryFixed, size: 20),
                ),
                title: Text(
                  template.name,
                  style: AppTypography.bodyMedium.copyWith(fontWeight: FontWeight.w600),
                ),
                subtitle: Text(
                  '${template.exercises.length} ${AppLocalizations.of(context)!.exercises}',
                  style: AppTypography.labelSmall.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline, size: 20),
                  color: AppColors.error,
                  onPressed: () {
                    ref.read(workoutControllerProvider.notifier).deleteTemplate(template.id);
                    Navigator.pop(ctx);
                  },
                ),
                onTap: () {
                  Navigator.pop(ctx);
                  _applyTemplate(template);
                },
              )),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  void _applyTemplate(WorkoutTemplate template) {
    setState(() {
      _selectedExercises.clear();
      _expandedExercise = null;

      for (final te in template.exercises) {
        final libItem = exerciseLibrary.firstWhere((e) => e.nameKey == te.nameKey);
        _selectedExercises[te.nameKey] = _ExerciseEntry(
          defaultSets: te.sets,
          defaultReps: te.reps,
          type: libItem.type,
          muscleGroupKeys: libItem.muscleGroupKeys,
        );
        _selectedExercises[te.nameKey]!.weightController.text = te.weightOrRpe.toString();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          _buildTopBar(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.marginMobile),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: AppSpacing.sm),
                    _buildRoutineSection(),
                    _buildLibrarySection(),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _buildTopBar() {
    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top,
        left: AppSpacing.marginMobile,
        right: AppSpacing.marginMobile,
        bottom: 12,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(bottom: BorderSide(color: AppColors.outlineVariant)),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => context.pop(),
            icon: const Icon(Icons.arrow_back_ios, color: AppColors.onSurface),
            padding: EdgeInsets.zero,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              AppLocalizations.of(context)!.createWorkout,
              style: AppTypography.headlineSmall.copyWith(
                fontStyle: FontStyle.italic,
                color: AppColors.primaryFixed,
                fontSize: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRoutineSection() {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        Text(
          l10n.addAsRoutine,
          style: AppTypography.labelBold.copyWith(
            color: AppColors.onSurfaceVariant,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          alignment: WrapAlignment.start,
          spacing: 12,
          runSpacing: 12,
          children: [
            _buildDayChip(DateTime.monday, l10n.mon),
            _buildDayChip(DateTime.tuesday, l10n.tue),
            _buildDayChip(DateTime.wednesday, l10n.wed),
            _buildDayChip(DateTime.thursday, l10n.thu),
            _buildDayChip(DateTime.friday, l10n.fri),
            _buildDayChip(DateTime.saturday, l10n.sat),
            _buildDayChip(DateTime.sunday, l10n.sun),
          ],
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildDayChip(int dayOfWeek, String label) {
    final selected = _routineDays.contains(dayOfWeek);
    return GestureDetector(
      onTap: () {
        setState(() {
          if (selected) {
            _routineDays.remove(dayOfWeek);
          } else {
            _routineDays.add(dayOfWeek);
          }
        });
      },
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: selected ? AppColors.primaryFixed : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? AppColors.primaryFixed : AppColors.outlineVariant,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: AppTypography.labelBold.copyWith(
              fontSize: 11,
              color: selected ? AppColors.onPrimaryFixed : AppColors.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLibrarySection() {
    final locale = Localizations.localeOf(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.exercises,
          style: AppTypography.labelBold.copyWith(
            color: AppColors.onSurfaceVariant,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _searchController,
          onChanged: (v) => setState(() => _searchQuery = v),
          style: AppTypography.bodyMedium.copyWith(fontSize: 14),
          decoration: InputDecoration(
            hintText: AppLocalizations.of(context)!.searchByMuscleOrExercise,
            hintStyle: AppTypography.labelSmall.copyWith(
              color: AppColors.onSurfaceVariant.withOpacity(0.5),
            ),
            prefixIcon: const Icon(Icons.search, size: 20),
            filled: true,
            fillColor: AppColors.surfaceContainerHighest,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(
                horizontal: 12, vertical: 10),
          ),
        ),
        const SizedBox(height: 12),
        ..._filteredLibrary.map((item) => _buildLibraryTile(item, locale)),
      ],
    );
  }

  Widget _buildLibraryTile(ExerciseLibraryItem item, Locale locale) {
    final isSelected = _selectedExercises.containsKey(item.nameKey);
    final isExpanded = _expandedExercise == item.nameKey;
    final entry = _selectedExercises[item.nameKey];

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: isSelected
            ? AppColors.primaryFixed.withOpacity(0.05)
            : AppColors.surfaceContainerHighest.withOpacity(0.5),
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(
          color: isSelected
              ? AppColors.primaryFixed.withOpacity(0.3)
              : AppColors.outlineVariant.withOpacity(0.3),
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primaryFixed.withOpacity(0.2)
                        : AppColors.primaryFixed.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    isSelected ? Icons.check : Icons.fitness_center,
                    color: AppColors.primaryFixed,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => _toggleExercise(item),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.localizedName(locale),
                                style: AppTypography.bodyMedium.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: isSelected
                                      ? AppColors.primaryFixed
                                      : AppColors.onSurface,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                item.localizedMuscleGroups(locale).join(', '),
                                style: AppTypography.labelSmall.copyWith(
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (isSelected && entry != null) ...[
                          Text(
                            entry.type == ExerciseType.strength
                                ? '${entry.setsController.text}×${entry.repsController.text}'
                                : entry.type == ExerciseType.duration
                                    ? '${entry.setsController.text}×${entry.secondaryController.text}s'
                                    : '${entry.setsController.text}×${entry.secondaryController.text}m',
                            style: AppTypography.labelSmall.copyWith(
                              color: AppColors.primaryFixed,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(width: 4),
                          GestureDetector(
                            onTap: () => _expandExercise(item.nameKey),
                            child: Icon(
                              isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                              color: AppColors.primaryFixed,
                              size: 24,
                            ),
                          ),
                        ] else ...[
                          Text(
                            item.type == ExerciseType.strength
                                ? '${item.defaultSets}×${item.defaultReps}'
                                : item.type == ExerciseType.duration
                                    ? '${item.defaultSets}×${item.defaultReps}s'
                                    : '${item.defaultSets}×${item.defaultReps}m',
                            style: AppTypography.labelSmall.copyWith(
                              color: AppColors.onSurfaceVariant,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (isSelected && isExpanded)
            _buildExpandedPanel(item),
        ],
      ),
    );
  }

  Widget _buildExpandedPanel(ExerciseLibraryItem item) {
    final entry = _selectedExercises[item.nameKey]!;
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerHighest.withOpacity(0.3),
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: _buildLabeledField(
                    controller: entry.setsController,
                    label: AppLocalizations.of(context)!.setsHint,
                  ),
                ),
                const SizedBox(width: 8),
                if (entry.type == ExerciseType.strength) ...[
                  Expanded(
                    child: _buildLabeledField(
                      controller: entry.repsController,
                      label: AppLocalizations.of(context)!.repsHint,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildLabeledField(
                      controller: entry.weightController,
                      label: _weightLabel,
                    ),
                  ),
                ] else if (entry.type == ExerciseType.duration) ...[
                  Expanded(
                    child: _buildLabeledField(
                      controller: entry.secondaryController,
                      label: AppLocalizations.of(context)!.duration,
                    ),
                  ),
                ] else if (entry.type == ExerciseType.distance) ...[
                  Expanded(
                    child: _buildLabeledField(
                      controller: entry.secondaryController,
                      label: AppLocalizations.of(context)!.distance,
                    ),
                  ),
                ],
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => _toggleExercise(item),
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: AppColors.error.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.close,
                        color: AppColors.error, size: 18),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabeledField({
    required TextEditingController controller,
    required String label,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          label,
          style: AppTypography.labelSmall.copyWith(
            color: AppColors.onSurfaceVariant,
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        TextFormField(
          controller: controller,
          keyboardType: TextInputType.number,
          onChanged: (_) => setState(() {}),
          textAlign: TextAlign.center,
          style: AppTypography.bodyMedium.copyWith(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.surfaceContainerHighest,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(
                horizontal: 8, vertical: 10),
            isDense: true,
          ),
        ),
      ],
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.marginMobile),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.outlineVariant)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _selectedExercises.isEmpty ? null : _saveTemplate,
                  icon: const Icon(Icons.bookmark_add, size: 18),
                  label: Text(
                    AppLocalizations.of(context)!.saveTemplate,
                    style: AppTypography.labelBold.copyWith(fontSize: 12),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primaryFixed,
                    side: const BorderSide(color: AppColors.primaryFixed),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _loadTemplate,
                  icon: const Icon(Icons.folder_open, size: 18),
                  label: Text(
                    AppLocalizations.of(context)!.loadTemplate,
                    style: AppTypography.labelBold.copyWith(fontSize: 12),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.onSurfaceVariant,
                    side: const BorderSide(color: AppColors.outlineVariant),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _selectedExercises.isEmpty ? null : _saveWorkout,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryFixed,
                foregroundColor: AppColors.onPrimaryFixed,
                disabledBackgroundColor: AppColors.surfaceContainerHighest,
                disabledForegroundColor: AppColors.onSurfaceVariant.withOpacity(0.5),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: const StadiumBorder(),
                elevation: 0,
              ),
              child: Text(
                AppLocalizations.of(context)!.saveWorkout,
                style: AppTypography.headlineSmall.copyWith(fontSize: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
