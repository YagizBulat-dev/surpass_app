import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/typography.dart';
import '../../../core/constants/spacing.dart';
import '../../../core/security/secure_storage_service.dart';
import '../../../shared/models/user_model.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../../l10n/app_localizations.dart';

class TrainingProfileScreen extends ConsumerStatefulWidget {
  const TrainingProfileScreen({super.key});

  @override
  ConsumerState<TrainingProfileScreen> createState() => _TrainingProfileScreenState();
}

class _TrainingProfileScreenState extends ConsumerState<TrainingProfileScreen>
    with SingleTickerProviderStateMixin {
  TrainingFocus _selectedFocus = TrainingFocus.hybrid;
  double _experienceYears = 3;
  late AnimationController _animController;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fadeAnim = CurvedAnimation(parent: _animController, curve: Curves.easeOut);
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  String _getLevelLabel(BuildContext context, int years) {
    final loc = AppLocalizations.of(context)!;
    if (years == 0) return loc.newStarter;
    if (years < 2) return loc.beginner;
    if (years < 5) return loc.intermediate;
    if (years < 8) return loc.advanced;
    return loc.eliteAthlete;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          _buildBackgroundBlurs(),
          SafeArea(
            child: Column(
              children: [
                _buildAppBar(),
                Expanded(
                  child: FadeTransition(
                    opacity: _fadeAnim,
                    child: SingleChildScrollView(
                      padding: EdgeInsets.symmetric(horizontal: AppSpacing.marginMobile),
                      child: Column(
                        children: [
                          const SizedBox(height: AppSpacing.sm),
                          _buildProgress(),
                          const SizedBox(height: AppSpacing.lg),
                          _buildHeader(),
                          const SizedBox(height: AppSpacing.lg),
                          _buildSelectionCards(),
                          const SizedBox(height: AppSpacing.lg),
                          _buildExperienceSlider(),
                          const SizedBox(height: 100),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          _buildBottomGradient(),
          _buildBottomAction(),
        ],
      ),
    );
  }

  Widget _buildBackgroundBlurs() {
    return Positioned.fill(
      child: IgnorePointer(
        child: Stack(
          children: [
            Positioned(
              top: MediaQuery.of(context).size.height * 0.15,
              left: -60,
              child: Container(
                width: 280,
                height: 280,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primaryFixed.withOpacity(0.06),
                ),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
                  child: const SizedBox.expand(),
                ),
              ),
            ),
            Positioned(
              bottom: MediaQuery.of(context).size.height * 0.3,
              right: -100,
              child: Container(
                width: 320,
                height: 320,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.surfaceContainerHighest.withOpacity(0.08),
                ),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 80, sigmaY: 80),
                  child: const SizedBox.expand(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleBack() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/onboarding/biometrics');
    }
  }

  Widget _buildAppBar() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.surfaceVariant, width: 1),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.marginMobile, vertical: AppSpacing.sm),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              onPressed: _handleBack,
              icon: const Icon(Icons.arrow_back, color: AppColors.primaryFixedDim),
            ),
            Text(
              AppLocalizations.of(context)!.forgeElite,
              style: AppTypography.displayLargeMobile.copyWith(
                color: AppColors.primaryFixed,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(width: 48),
          ],
        ),
      ),
    );
  }

  Widget _buildProgress() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              AppLocalizations.of(context)!.step2Training,
              style: AppTypography.labelBold.copyWith(
                color: AppColors.primaryFixed,
                letterSpacing: 1.2,
              ),
            ),
            Text(
              AppLocalizations.of(context)!.percent66,
              style: AppTypography.labelSmall.copyWith(color: AppColors.onSurfaceVariant),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
          child: SizedBox(
            height: 6,
            child: LinearProgressIndicator(
              value: 0.66,
              backgroundColor: AppColors.surfaceContainerHighest,
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryFixed),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Text(
          AppLocalizations.of(context)!.mainFocus,
          style: AppTypography.headlineMedium.copyWith(color: AppColors.onSurface),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 4),
        Text(
          AppLocalizations.of(context)!.trainingFocusDesc,
          style: AppTypography.bodyMedium.copyWith(color: AppColors.onSurfaceVariant),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildSelectionCards() {
    final loc = AppLocalizations.of(context)!;
    final items = [
      (TrainingFocus.calisthenics, loc.calisthenics, loc.calisthenicsSub, Icons.fitness_center),
      (TrainingFocus.bodybuilding, loc.bodybuilding, loc.bodybuildingSub, Icons.sports_gymnastics),
      (TrainingFocus.hybrid, loc.hybridCrossfit, loc.hybridSub, Icons.bolt),
    ];

    return Column(
      children: items.map((entry) {
        final (focus, title, subtitle, icon) = entry;
        final isSelected = _selectedFocus == focus;

        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.gutter),
          child: GestureDetector(
            onTap: () => setState(() => _selectedFocus = focus),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLow,
                border: Border.all(
                  color: isSelected ? AppColors.primaryFixed : AppColors.surfaceVariant,
                  width: isSelected ? 2 : 1,
                ),
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: AppColors.primaryFixed.withOpacity(0.15),
                          blurRadius: 20,
                          spreadRadius: 0,
                        ),
                      ]
                    : null,
              ),
              child: Row(
                children: [
                  if (isSelected)
                    Padding(
                      padding: const EdgeInsets.only(right: AppSpacing.sm),
                      child: Icon(Icons.check_circle, color: AppColors.primaryFixed),
                    ),
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primaryFixed.withOpacity(0.1)
                          : AppColors.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                    ),
                    child: Icon(
                      icon,
                      color: isSelected ? AppColors.primaryFixed : AppColors.onSurfaceVariant,
                      size: 32,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: AppTypography.headlineSmall.copyWith(
                            color: isSelected ? AppColors.primaryFixed : AppColors.onSurface,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          subtitle.toUpperCase(),
                          style: AppTypography.labelSmall.copyWith(
                            color: isSelected
                                ? AppColors.primaryFixedDim
                                : AppColors.onSurfaceVariant,
                            letterSpacing: 1.2,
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
    );
  }

  Widget _buildExperienceSlider() {
    final loc = AppLocalizations.of(context)!;
    final labels = [loc.rookie, loc.beginner, loc.intermediate, loc.advanced, loc.elite];

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.surfaceVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                loc.yearsExperience,
                style: AppTypography.headlineSmall.copyWith(color: AppColors.onSurface),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primaryFixed,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                ),
                child: Text(
                  '${_experienceYears.toInt()} ${_experienceYears == 1 ? loc.year : loc.yearsPlural} - ${_getLevelLabel(context, _experienceYears.toInt())}',
                  style: AppTypography.labelBold.copyWith(color: AppColors.onPrimaryFixed),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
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

  Widget _buildBottomGradient() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      height: 120,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [
              AppColors.background,
              AppColors.background.withOpacity(0.9),
              AppColors.background.withOpacity(0.0),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomAction() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.marginMobile),
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: AppColors.surfaceContainerHighest, width: 1),
          ),
        ),
        child: Row(
          children: [
            GestureDetector(
              onTap: _handleBack,
              child: Row(
                children: [
                  const Icon(Icons.chevron_left, color: AppColors.onSurfaceVariant),
                  Text(
                    AppLocalizations.of(context)!.back,
                    style: AppTypography.labelBold.copyWith(color: AppColors.onSurfaceVariant),
                  ),
                ],
              ),
            ),
            const Spacer(),
            PrimaryButton(
              label: AppLocalizations.of(context)!.nextStep,
              icon: Icons.arrow_forward,
              isFullWidth: false,
              onPressed: () async {
                final storage = SecureStorageService();
                await storage.write(SecureStorageService.selectedTrainingFocus, _selectedFocus.name);
                await storage.write(SecureStorageService.selectedExperienceYears, _experienceYears.round().toString());
                context.go('/onboarding/unlock-goals');
              },
            ),
          ],
        ),
      ),
    );
  }
}
