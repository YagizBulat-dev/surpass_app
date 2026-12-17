import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/typography.dart';
import '../../../core/constants/spacing.dart';
import '../../../core/security/secure_storage_service.dart';
import '../../../core/firestore_service.dart';
import '../../../features/auth/controllers/auth_controller.dart';
import '../../../shared/models/user_model.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../../l10n/app_localizations.dart';

class UnlockGoalsScreen extends ConsumerStatefulWidget {
  const UnlockGoalsScreen({super.key});

  @override
  ConsumerState<UnlockGoalsScreen> createState() => _UnlockGoalsScreenState();
}

class _UnlockGoalsScreenState extends ConsumerState<UnlockGoalsScreen>
    with SingleTickerProviderStateMixin {
  final Set<String> _selectedSupplements = {};
  late AnimationController _animController;
  late Animation<double> _fadeAnim;

  late List<String> _supplements;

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
  void didChangeDependencies() {
    super.didChangeDependencies();
    final loc = AppLocalizations.of(context)!;
    _supplements = [loc.creatine, loc.wheyProtein, loc.preWorkout, loc.none];
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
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

  void _handleGeneratePlan() async {
    final storage = SecureStorageService();
    await storage.write(SecureStorageService.selectedSupplements, _selectedSupplements.join(','));
    await storage.write(SecureStorageService.onboardingComplete, 'true');

    final user = ref.read(authControllerProvider).valueOrNull;
    if (user == null) return;

    final biometrics = await SecureStorageService.loadBiometricsFromStorage();
    final trainingProfile = await SecureStorageService.loadTrainingProfileFromStorage();

    final updatedUser = user.copyWith(
      biometrics: biometrics,
      trainingProfile: trainingProfile,
      supplements: _selectedSupplements.toList(),
      isProfileCompleted: true,
    );

    final firestore = FirestoreService();
    await firestore.writeDoc(firestore.userDoc(user.id), {
      'isProfileCompleted': true,
      'biometrics': {
        'heightCm': biometrics.heightCm,
        'weightKg': biometrics.weightKg,
        'age': biometrics.age,
        'gender': biometrics.gender.name,
      },
      'trainingProfile': {
        'focus': trainingProfile.focus.name,
        'experienceYears': trainingProfile.experienceYears,
      },
      'supplements': _selectedSupplements.toList(),
    });

    ref.read(authControllerProvider.notifier).updateProfile(updatedUser);
    if (mounted) context.go('/ai-coach?fromOnboarding=true');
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
                          _buildSupplementChecklist(),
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
              top: MediaQuery.of(context).size.height * 0.2,
              right: -80,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primaryFixed.withOpacity(0.07),
                ),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
                  child: const SizedBox.expand(),
                ),
              ),
            ),
            Positioned(
              bottom: MediaQuery.of(context).size.height * 0.35,
              left: -100,
              child: Container(
                width: 280,
                height: 280,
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
      context.go('/onboarding/training-profile');
    }
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.marginMobile, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: _handleBack,
            icon: const Icon(Icons.arrow_back, color: AppColors.onSurface),
          ),
          Text(
            AppLocalizations.of(context)!.onboardingTitle,
            style: AppTypography.headlineSmall.copyWith(
              color: AppColors.primaryContainer,
              fontWeight: FontWeight.w800,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.help_outline, color: AppColors.onSurface),
          ),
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
              AppLocalizations.of(context)!.step3Goals,
              style: AppTypography.labelBold.copyWith(
                color: AppColors.primaryContainer,
                letterSpacing: 1.5,
              ),
            ),
            Text(
              AppLocalizations.of(context)!.percent100,
              style: AppTypography.labelBold.copyWith(color: AppColors.primaryContainer),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
          child: SizedBox(
            height: 8,
            child: LinearProgressIndicator(
              value: 1.0,
              backgroundColor: AppColors.surfaceContainerHighest,
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryContainer),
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
          AppLocalizations.of(context)!.supplementsHeader,
          style: AppTypography.displayLargeMobile.copyWith(color: AppColors.onSurface),
        ),
        const SizedBox(height: 4),
        Text(
          AppLocalizations.of(context)!.supplementsDesc,
          style: AppTypography.bodyMedium.copyWith(color: AppColors.onSurfaceVariant),
        ),
      ],
    );
  }

  Widget _buildSupplementChecklist() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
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
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        supplement,
                        style: AppTypography.bodyLarge.copyWith(
                          color: isSelected ? AppColors.primaryContainer : AppColors.onSurface,
                        ),
                      ),
                      SizedBox(
                        width: 24,
                        height: 24,
                        child: Checkbox(
                          value: isSelected,
                          onChanged: (_) => _toggleSupplement(supplement),
                          activeColor: AppColors.primaryContainer,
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
                Divider(color: AppColors.surfaceContainerHighest),
            ],
          );
        }).toList(),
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
        child: PrimaryButton(
          label: AppLocalizations.of(context)!.generateAIPlan,
          onPressed: _handleGeneratePlan,
        ),
      ),
    );
  }
}
