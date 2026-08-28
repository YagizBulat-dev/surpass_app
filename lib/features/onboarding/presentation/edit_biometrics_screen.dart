import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/typography.dart';
import '../../../core/constants/spacing.dart';
import '../../../core/providers.dart';
import '../../../features/auth/controllers/auth_controller.dart';
import '../../../shared/models/user_model.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../../l10n/app_localizations.dart';

class EditBiometricsScreen extends ConsumerStatefulWidget {
  const EditBiometricsScreen({super.key});

  @override
  ConsumerState<EditBiometricsScreen> createState() => _EditBiometricsScreenState();
}

class _EditBiometricsScreenState extends ConsumerState<EditBiometricsScreen> {
  late Gender _selectedGender;
  late TextEditingController _ageController;
  late TextEditingController _heightController;
  late TextEditingController _weightController;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _selectedGender = Gender.other;
    _ageController = TextEditingController(text: '');
    _heightController = TextEditingController(text: '');
    _weightController = TextEditingController(text: '');
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isInitialized) {
      _loadCurrentValues();
      _isInitialized = true;
    }
  }

  void _loadCurrentValues() {
    final user = ref.read(authControllerProvider).valueOrNull;
    if (user != null) {
      _selectedGender = user.biometrics.gender;
      _ageController = TextEditingController(text: user.biometrics.age > 0 ? '${user.biometrics.age}' : '');
      _heightController = TextEditingController(text: user.biometrics.heightCm > 0 ? '${user.biometrics.heightCm}' : '');
      _weightController = TextEditingController(text: user.biometrics.weightKg > 0 ? '${user.biometrics.weightKg}' : '');
    }
  }

  @override
  void dispose() {
    _ageController.dispose();
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  Future<void> _saveBiometrics() async {
    final user = ref.read(authControllerProvider).valueOrNull;
    if (user == null) return;

    final age = int.tryParse(_ageController.text.trim()) ?? user.biometrics.age;
    final height = double.tryParse(_heightController.text.trim()) ?? user.biometrics.heightCm;
    final weight = double.tryParse(_weightController.text.trim()) ?? user.biometrics.weightKg;

    final updatedBiometrics = BiometricModel(
      heightCm: height,
      weightKg: weight,
      age: age,
      gender: _selectedGender,
    );

    final updatedUser = user.copyWith(biometrics: updatedBiometrics);

    final firestore = ref.read(firestoreServiceProvider);
    await firestore.writeDoc(firestore.userDoc(user.id), {
      'biometrics': {
        'heightCm': height,
        'weightKg': weight,
        'age': age,
        'gender': _selectedGender.name,
      },
    });

    ref.read(authControllerProvider.notifier).updateProfile(updatedUser);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.biometricsUpdated),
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
                    _buildGenderSelection(),
                    const SizedBox(height: 24),
                    _buildAgeInput(),
                    const SizedBox(height: 16),
                    _buildHeightWeightRow(),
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
            AppLocalizations.of(context)!.editBiometrics,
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
          AppLocalizations.of(context)!.updateStats,
          style: AppTypography.headlineMedium.copyWith(color: AppColors.onSurface),
        ),
        const SizedBox(height: 8),
        Text(
          AppLocalizations.of(context)!.biometricsUpdateDesc,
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
          loc.gender,
          style: AppTypography.labelBold.copyWith(
            color: AppColors.onSurface,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: items.map((entry) {
            final (gender, label, icon) = entry;
            final isSelected = _selectedGender == gender;

            return Expanded(
              child: GestureDetector(
                onTap: () => setState(() => _selectedGender = gender),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLow,
                    border: Border.all(
                      color: isSelected ? AppColors.primaryFixed : AppColors.surfaceContainerHighest,
                      width: isSelected ? 2 : 1,
                    ),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    boxShadow: isSelected
                        ? [BoxShadow(color: AppColors.primaryFixed.withOpacity(0.3), blurRadius: 8)]
                        : null,
                  ),
                  child: Column(
                    children: [
                      Icon(
                        icon,
                        color: isSelected ? AppColors.primaryFixed : AppColors.onSurfaceVariant,
                        size: 28,
                      ),
                      const SizedBox(height: 8),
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.age,
          style: AppTypography.labelBold.copyWith(
            color: AppColors.onSurface,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            border: Border(
              bottom: BorderSide(
                color: AppColors.outlineVariant,
                width: 2,
              ),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _ageController,
                  keyboardType: TextInputType.number,
                  style: AppTypography.headlineMedium.copyWith(color: AppColors.primaryFixed),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: '25',
                    hintStyle: AppTypography.headlineMedium.copyWith(color: AppColors.surfaceContainerHighest),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Text(
                  AppLocalizations.of(context)!.years,
                  style: AppTypography.labelSmall.copyWith(color: AppColors.onSurfaceVariant),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHeightWeightRow() {
    final loc = AppLocalizations.of(context)!;
    return Row(
      children: [
        Expanded(
          child: _buildMetricInput(loc.height, _heightController, loc.cm),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildMetricInput(loc.weightLabel, _weightController, loc.kg),
        ),
      ],
    );
  }

  Widget _buildMetricInput(String label, TextEditingController controller, String unit) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.labelBold.copyWith(
            color: AppColors.onSurface,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            border: Border(
              bottom: BorderSide(color: AppColors.outlineVariant, width: 2),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: controller,
                  keyboardType: TextInputType.number,
                  style: AppTypography.headlineMedium.copyWith(color: AppColors.primaryFixed),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: label == 'Height' ? '180' : '72.5',
                    hintStyle: AppTypography.headlineMedium.copyWith(color: AppColors.surfaceContainerHighest),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Text(
                  unit,
                  style: AppTypography.labelSmall.copyWith(color: AppColors.onSurfaceVariant),
                ),
              ),
            ],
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
        onPressed: _saveBiometrics,
      ),
    );
  }
}
