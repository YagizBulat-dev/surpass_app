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
import '../../auth/controllers/auth_controller.dart';

class BiometricsScreen extends ConsumerStatefulWidget {
  const BiometricsScreen({super.key});

  @override
  ConsumerState<BiometricsScreen> createState() => _BiometricsScreenState();
}

class _BiometricsScreenState extends ConsumerState<BiometricsScreen>
    with SingleTickerProviderStateMixin {
  Gender _selectedGender = Gender.male;
  final _ageController = TextEditingController(text: '25');
  final _heightController = TextEditingController(text: '180');
  final _weightController = TextEditingController(text: '72.5');
  bool _ageFocused = false;
  bool _heightFocused = false;
  bool _weightFocused = false;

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
    _ageController.dispose();
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  void _handleNext() async {
    final storage = SecureStorageService();
    await storage.write(SecureStorageService.selectedGender, _selectedGender.name);
    await storage.write(SecureStorageService.selectedAge, _ageController.text.trim());
    await storage.write(SecureStorageService.selectedHeight, _heightController.text.trim());
    await storage.write(SecureStorageService.selectedWeight, _weightController.text.trim());
    context.go('/onboarding/training-profile');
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
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildProgress(),
                          const SizedBox(height: AppSpacing.lg),
                          _buildHeader(),
                          const SizedBox(height: AppSpacing.lg),
                          _buildGenderSelection(),
                          const SizedBox(height: AppSpacing.md),
                          _buildAgeInput(),
                          const SizedBox(height: AppSpacing.md),
                          _buildHeightWeightRow(),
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
              top: MediaQuery.of(context).size.height * 0.25,
              right: -80,
              child: Container(
                width: 256,
                height: 256,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primaryFixed.withOpacity(0.08),
                ),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 120, sigmaY: 120),
                  child: const SizedBox.expand(),
                ),
              ),
            ),
            Positioned(
              bottom: MediaQuery.of(context).size.height * 0.25,
              left: -80,
              child: Container(
                width: 320,
                height: 320,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.surfaceContainerHighest.withOpacity(0.1),
                ),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
                  child: const SizedBox.expand(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.marginMobile, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () async {
              if (context.canPop()) {
                context.pop();
                return;
              }
              await ref.read(authControllerProvider.notifier).signOut();
              if (mounted) context.go('/login');
            },
            icon: const Icon(Icons.arrow_back, color: AppColors.primaryFixed),
          ),
          Text(
            AppLocalizations.of(context)!.surpassLabel,
            style: AppTypography.headlineMedium.copyWith(
              color: AppColors.primaryFixed,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(width: 48),
        ],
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
              AppLocalizations.of(context)!.step1Biometrics,
              style: AppTypography.labelBold.copyWith(color: AppColors.primaryFixed),
            ),
            Text(
              AppLocalizations.of(context)!.percent33,
              style: AppTypography.labelSmall.copyWith(color: AppColors.onSurfaceVariant),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
          child: SizedBox(
            height: 4,
            child: LinearProgressIndicator(
              value: 0.33,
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
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.tellUsAbout,
          style: AppTypography.headlineMedium.copyWith(color: AppColors.onSurface),
        ),
        const SizedBox(height: 4),
        Text(
          AppLocalizations.of(context)!.biometricsDesc,
          style: AppTypography.bodyMedium.copyWith(color: AppColors.onSurfaceVariant),
        ),
      ],
    );
  }

  Widget _buildGenderSelection() {
    final loc = AppLocalizations.of(context)!;
    final items = [
      (Gender.male, loc.male, Icons.male),
      (Gender.female, loc.female, Icons.female),
      (Gender.other, loc.other, Icons.transgender),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          loc.genderSection,
          style: AppTypography.labelBold.copyWith(
            color: AppColors.onSurface,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: items.map((entry) {
            final (gender, label, icon) = entry;
            final isSelected = _selectedGender == gender;

            return Expanded(
              child: GestureDetector(
                onTap: () => setState(() => _selectedGender = gender),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOut,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLow,
                    border: Border.all(
                      color: isSelected ? AppColors.primaryFixed : AppColors.surfaceContainerHighest,
                      width: isSelected ? 2 : 1,
                    ),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: AppColors.primaryFixed.withOpacity(0.3),
                              blurRadius: 15,
                              spreadRadius: 1,
                            ),
                          ]
                        : null,
                  ),
                  child: Column(
                    children: [
                      Icon(
                        icon,
                        color: isSelected ? AppColors.primaryFixed : AppColors.onSurfaceVariant,
                        size: 28,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        label,
                        style: AppTypography.labelBold.copyWith(
                          color: isSelected ? AppColors.primaryFixed : AppColors.onSurfaceVariant,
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

  Widget _buildAgeInput() {
    return _buildInputField(
      label: AppLocalizations.of(context)!.ageLabel,
      unit: AppLocalizations.of(context)!.years,
      controller: _ageController,
      hint: '25',
      isFocused: _ageFocused,
      onFocusChange: (focused) => setState(() => _ageFocused = focused),
    );
  }

  Widget _buildHeightWeightRow() {
    return Row(
      children: [
        Expanded(
          child: _buildInputField(
            label: AppLocalizations.of(context)!.heightLabel,
            unit: AppLocalizations.of(context)!.cm,
            controller: _heightController,
            hint: '180',
            isFocused: _heightFocused,
            onFocusChange: (focused) => setState(() => _heightFocused = focused),
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: _buildInputField(
            label: AppLocalizations.of(context)!.weightLabelInput,
            unit: AppLocalizations.of(context)!.kg,
            controller: _weightController,
            hint: '85',
            isFocused: _weightFocused,
            onFocusChange: (focused) => setState(() => _weightFocused = focused),
          ),
        ),
      ],
    );
  }

  Widget _buildInputField({
    required String label,
    required String unit,
    required TextEditingController controller,
    required String hint,
    required bool isFocused,
    required ValueChanged<bool> onFocusChange,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.labelBold.copyWith(
            color: AppColors.onSurface,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Focus(
          onFocusChange: onFocusChange,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              border: Border(
                bottom: BorderSide(
                  color: isFocused ? AppColors.primaryFixed : AppColors.surfaceContainerHighest,
                  width: 2,
                ),
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.sm),
            child: Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: controller,
                    keyboardType: TextInputType.number,
                    style: AppTypography.headlineMedium.copyWith(color: AppColors.onSurface),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: hint,
                      hintStyle: AppTypography.headlineMedium.copyWith(
                        color: AppColors.surfaceContainerHighest,
                      ),
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
                Text(
                  unit,
                  style: AppTypography.labelSmall.copyWith(color: AppColors.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ),
      ],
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
        child: PrimaryButton(
          label: AppLocalizations.of(context)!.nextStep,
          icon: Icons.arrow_forward,
          onPressed: _handleNext,
        ),
      ),
    );
  }
}
