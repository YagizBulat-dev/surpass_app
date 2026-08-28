import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/typography.dart';
import '../../../core/constants/spacing.dart';
import '../../../core/firestore_service.dart';
import '../../../core/security/secure_storage_service.dart';
import '../../../features/auth/controllers/auth_controller.dart';
import '../../../shared/models/user_model.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../../l10n/app_localizations.dart';

class EditTrainingProfileScreen extends ConsumerStatefulWidget {
  const EditTrainingProfileScreen({super.key});

  @override
  ConsumerState<EditTrainingProfileScreen> createState() => _EditTrainingProfileScreenState();
}

class _EditTrainingProfileScreenState extends ConsumerState<EditTrainingProfileScreen> {
  late TrainingFocus _selectedFocus;
  double _experienceYears = 3;
  final Set<String> _selectedSupplements = {};
  bool _isInitialized = false;

  late List<String> _supplements;

  @override
  void initState() {
    super.initState();
    _selectedFocus = TrainingFocus.hybrid;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isInitialized) {
      final loc = AppLocalizations.of(context)!;
      _supplements = [loc.creatine, loc.wheyProtein, loc.preWorkout, loc.none];
      _loadCurrentValues();
      _isInitialized = true;
    }
  }

  void _loadCurrentValues() {
    final user = ref.read(authControllerProvider).valueOrNull;
    if (user != null) {
      _selectedFocus = user.trainingProfile.focus;
      _experienceYears = user.trainingProfile.experienceYears.toDouble();
      _selectedSupplements.addAll(user.supplements);
    }
  }

  void _toggleSupplement(String supplement) {
    final loc = AppLocalizations.of(context)!;
    setState(() {
      if (supplement == loc.none) {
        if (_selectedSupplements.contains(loc.none)) {
          _selectedSupplements.remove(loc.none);
        } else {
          _selectedSupplements.clear();
          _selectedSupplements.add(loc.none);
        }
      } else {
        _selectedSupplements.remove(loc.none);
        if (_selectedSupplements.contains(supplement)) {
          _selectedSupplements.remove(supplement);
        } else {
          _selectedSupplements.add(supplement);
        }
      }
    });
  }

  Future<void> _saveProfile() async {
    final user = ref.read(authControllerProvider).valueOrNull;
    if (user == null) return;

    final trainingProfile = TrainingProfileModel(
      focus: _selectedFocus,
      experienceYears: _experienceYears.round(),
    );

    final updatedUser = user.copyWith(
      trainingProfile: trainingProfile,
      supplements: _selectedSupplements.toList(),
    );

    await ref.read(authControllerProvider.notifier).updateProfile(updatedUser);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.trainingUpdated),
          backgroundColor: AppColors.primaryFixed,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.marginMobile),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 24),
                    _buildHeader(),
                    const SizedBox(height: 24),
                    _buildFocusSelection(),
                    const SizedBox(height: 24),
                    _buildExperienceSlider(),
                    const SizedBox(height: 24),
                    _buildSupplementChecklist(),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
            _buildBottomAction(),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.marginMobile, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () => context.pop(),
            icon: const Icon(Icons.arrow_back_ios, color: AppColors.onSurfaceVariant),
          ),
          Text(
            AppLocalizations.of(context)!.editProfileTitle,
            style: AppTypography.headlineSmall.copyWith(
              color: AppColors.primaryFixed,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.trainingSupplements,
          style: AppTypography.headlineMedium.copyWith(color: AppColors.onSurface),
        ),
        const SizedBox(height: 8),
        Text(
          AppLocalizations.of(context)!.updateTrainingDesc,
          style: AppTypography.bodyMedium.copyWith(color: AppColors.onSurfaceVariant),
        ),
      ],
    );
  }

  Widget _buildFocusSelection() {
    final loc = AppLocalizations.of(context)!;
    final items = [
      (TrainingFocus.calisthenics, loc.calisthenics, loc.calisthenicsSub, Icons.fitness_center),
      (TrainingFocus.bodybuilding, loc.bodybuilding, loc.bodybuildingSub, Icons.sports_gymnastics),
      (TrainingFocus.hybrid, loc.hybridCrossfit, loc.hybridSub, Icons.bolt),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          loc.trainingFocusSection,
          style: AppTypography.labelBold.copyWith(
            color: AppColors.onSurface,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 12),
        Column(
          children: items.map((entry) {
            final (focus, title, subtitle, icon) = entry;
            final isSelected = _selectedFocus == focus;

            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: GestureDetector(
                onTap: () => setState(() => _selectedFocus = focus),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLow,
                    border: Border.all(
                      color: isSelected ? AppColors.primaryFixed : AppColors.outlineVariant,
                      width: isSelected ? 2 : 1,
                    ),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    boxShadow: isSelected
                        ? [BoxShadow(color: AppColors.primaryFixed.withOpacity(0.3), blurRadius: 12)]
                        : null,
                  ),
                  child: Row(
                    children: [
                      if (isSelected)
                        const Padding(
                          padding: EdgeInsets.only(right: 12),
                          child: Icon(Icons.check_circle, color: AppColors.primaryFixed),
                        ),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primaryFixed.withOpacity(0.1)
                              : AppColors.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                        ),
                        child: Icon(
                          icon,
                          color: isSelected ? AppColors.primaryFixed : AppColors.onSurfaceVariant,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: AppTypography.headlineSmall.copyWith(
                                color: isSelected ? AppColors.primaryFixed : AppColors.onSurface,
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              subtitle,
                              style: AppTypography.labelSmall.copyWith(
                                color: isSelected
                                    ? AppColors.primaryFixedDim
                                    : AppColors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildExperienceSlider() {
    final loc = AppLocalizations.of(context)!;
    final labels = [loc.rookie, loc.beginner, loc.intermediate, loc.advanced, loc.elite];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                loc.yearsExperience,
                style: AppTypography.headlineSmall.copyWith(color: AppColors.onSurface, fontSize: 16),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primaryFixed,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${_experienceYears.toInt()} ${_experienceYears == 1 ? loc.year : loc.yearsPlural}',
                  style: AppTypography.labelBold.copyWith(color: AppColors.onPrimaryFixed),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: AppColors.primaryFixed,
              inactiveTrackColor: AppColors.surfaceContainerHighest,
              thumbColor: AppColors.primaryFixed,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12),
              overlayShape: const RoundSliderOverlayShape(overlayRadius: 20),
              overlayColor: AppColors.primaryFixed.withOpacity(0.15),
            ),
            child: Slider(
              value: _experienceYears,
              min: 0,
              max: 10,
              divisions: 10,
              onChanged: (value) => setState(() => _experienceYears = value),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: labels.map((label) => Text(
                  label,
                  style: AppTypography.labelSmall.copyWith(color: AppColors.onSurfaceVariant),
                )).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSupplementChecklist() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.supplementsSection,
          style: AppTypography.labelBold.copyWith(
            color: AppColors.onSurface,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            border: Border.all(color: AppColors.surfaceContainerHighest),
          ),
          child: Column(
            children: _supplements.map((supplement) {
              final isSelected = _selectedSupplements.contains(supplement);
              return Column(
                children: [
                  GestureDetector(
                    onTap: () => _toggleSupplement(supplement),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            supplement,
                            style: AppTypography.bodyLarge.copyWith(
                              color: isSelected ? AppColors.primaryFixed : AppColors.onSurface,
                            ),
                          ),
                          SizedBox(
                            width: 24,
                            height: 24,
                            child: Checkbox(
                              value: isSelected,
                              onChanged: (_) => _toggleSupplement(supplement),
                              activeColor: AppColors.primaryFixed,
                              checkColor: AppColors.onPrimaryFixed,
                              side: const BorderSide(color: AppColors.outlineVariant),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (supplement != _supplements.last)
                    const Divider(color: AppColors.surfaceContainerHighest),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomAction() {
    return Padding(
      padding: EdgeInsets.all(AppSpacing.marginMobile),
      child: PrimaryButton(
        label: AppLocalizations.of(context)!.saveChanges,
        onPressed: _saveProfile,
      ),
    );
  }
}
