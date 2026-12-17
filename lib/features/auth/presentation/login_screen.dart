import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/typography.dart';
import '../../../core/constants/spacing.dart';
import '../../../core/security/secure_storage_service.dart';
import '../../../core/utils/validators.dart';
import '../../../features/auth/controllers/auth_controller.dart';
import '../../../shared/models/user_model.dart';
import '../../../shared/widgets/segmented_control.dart';
import '../../../shared/widgets/input_field.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../../l10n/app_localizations.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  int _selectedTab = 0;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _isUsernameTaken = false;
  bool _isCheckingUsername = false;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _usernameController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _usernameController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _clearControllers() {
    _emailController.clear();
    _passwordController.clear();
    _usernameController.clear();
    _confirmPasswordController.clear();
    setState(() {
      _isUsernameTaken = false;
      _isCheckingUsername = false;
    });
  }

  void _showForgotPasswordModal() {
    final resetEmailController = TextEditingController();
    final messenger = ScaffoldMessenger.of(context);

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surfaceContainerLow,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.marginMobile,
            24,
            AppSpacing.marginMobile,
            MediaQuery.of(context).viewInsets.bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                AppLocalizations.of(context)!.resetPassword,
                style: AppTypography.headlineSmall.copyWith(color: AppColors.onSurface),
              ),
              const SizedBox(height: 8),
              Text(
                AppLocalizations.of(context)!.resetPasswordDesc,
                style: AppTypography.bodyMedium.copyWith(color: AppColors.onSurfaceVariant),
              ),
              const SizedBox(height: 20),
              InputField(
                label: AppLocalizations.of(context)!.emailHint,
                hint: AppLocalizations.of(context)!.emailHint,
                controller: resetEmailController,
                validator: (value) => Validators.email(context, value),
                keyboardType: TextInputType.emailAddress,
                prefixIcon: const Icon(Icons.email_outlined, color: AppColors.secondary),
              ),
              const SizedBox(height: 20),
              PrimaryButton(
                label: AppLocalizations.of(context)!.sendResetLink,
                isLoading: false,
                onPressed: () async {
                  if (resetEmailController.text.trim().isEmpty) return;
                  try {
                    await ref.read(authControllerProvider.notifier).forgotPassword(
                          email: resetEmailController.text.trim(),
                        );
                    if (mounted) {
                      Navigator.pop(context);
                      messenger.showSnackBar(
                        SnackBar(
                          content: Text(AppLocalizations.of(context)!.passwordResetSent),
                          backgroundColor: AppColors.primaryFixed,
                        ),
                      );
                    }
                  } catch (e) {
                    if (mounted) {
                      Navigator.pop(context);
                      messenger.showSnackBar(
                        SnackBar(
                          content: Text(e.toString()),
                          backgroundColor: AppColors.errorContainer,
                        ),
                      );
                    }
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _handleDevLogin() async {
    final authController = ref.read(authControllerProvider.notifier);
    final messenger = ScaffoldMessenger.of(context);

    try {
      await authController.devLogin();
      if (!mounted) return;
      final onboardingDone =
          await SecureStorageService().read(
            SecureStorageService.onboardingComplete,
          ) ==
          'true';
      if (!mounted) return;
      context.go(onboardingDone ? '/dashboard' : '/onboarding/biometrics');
    } catch (e) {
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(e.toString()),
            backgroundColor: AppColors.errorContainer,
          ),
        );
      }
    }
  }

  void _onUsernameChanged(String value) {
    if (value.length < 3) {
      setState(() {
        _isUsernameTaken = false;
        _isCheckingUsername = false;
      });
      return;
    }

    setState(() => _isCheckingUsername = true);

    Future.delayed(const Duration(milliseconds: 500), () async {
      if (_usernameController.text == value && value.length >= 3) {
        try {
          final isTaken = await ref.read(authControllerProvider.notifier).checkUsername(value);
          if (mounted && _usernameController.text == value) {
            setState(() {
              _isUsernameTaken = isTaken;
              _isCheckingUsername = false;
            });
          }
        } catch (e) {
          if (mounted) {
            setState(() {
              _isCheckingUsername = false;
            });
          }
        }
      }
    });
  }

  void _handleContinue() async {
    final authController = ref.read(authControllerProvider.notifier);
    final messenger = ScaffoldMessenger.of(context);

    try {
      if (_selectedTab == 0) {
        await authController.signIn(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );
        if (!mounted) return;
        final isProfileCompleted =
            ref.read(authControllerProvider).valueOrNull?.isProfileCompleted ==
            true;
        context.go(
          isProfileCompleted ? '/dashboard' : '/onboarding/biometrics',
        );
      } else {
        if (!_formKey.currentState!.validate()) return;
        if (_isUsernameTaken || _isCheckingUsername) return;
        final email = _emailController.text.trim();
        final username = _usernameController.text.trim();
        final password = _passwordController.text;

        _clearControllers();

        final user = UserModel(
          id: '',
          email: email,
          username: username,
          displayName: username,
          biometrics: const BiometricModel(
            heightCm: 0,
            weightKg: 0,
            age: 0,
            gender: Gender.other,
          ),
          trainingProfile: const TrainingProfileModel(
            focus: TrainingFocus.calisthenics,
            experienceYears: 0,
          ),
          createdAt: DateTime.now(),
        );
        await authController.signUp(user: user, password: password);
        await ref.read(authControllerProvider.notifier).signOut();
        if (mounted) context.go('/login');
      }
    } catch (e) {
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(e.toString()),
            backgroundColor: AppColors.errorContainer,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(authControllerProvider).isLoading;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.marginMobile),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 48),
                _buildHeader(),
                const SizedBox(height: 32),
                SegmentedControl(
                  labels: [AppLocalizations.of(context)!.signIn, AppLocalizations.of(context)!.signUp],
                  selectedIndex: _selectedTab,
                  onChanged: (index) {
                    setState(() {
                      _selectedTab = index;
                      _emailController.clear();
                      _passwordController.clear();
                      _usernameController.clear();
                      _confirmPasswordController.clear();
                      _isUsernameTaken = false;
                      _isCheckingUsername = false;
                    });
                  },
                ),
                const SizedBox(height: 24),
                _buildForm(),
                const SizedBox(height: 16),
                PrimaryButton(
                  label: _selectedTab == 0 ? AppLocalizations.of(context)!.continueBtn : AppLocalizations.of(context)!.createAccount,
                  onPressed: isLoading ? null : _handleContinue,
                  isLoading: isLoading,
                ),
                const SizedBox(height: 24),
                _buildDivider(),
                const SizedBox(height: 24),
                _buildSocialButtons(),
                const SizedBox(height: 16),
                TextButton(
                  onPressed: isLoading ? null : _handleDevLogin,
                  child: Text(
                    AppLocalizations.of(context)!.devLogin,
                    style: AppTypography.labelSmall.copyWith(
                      color: AppColors.secondary.withOpacity(0.5),
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                _buildFooter(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.bolt,
              color: AppColors.primaryFixed,
              size: 32,
            ),
            const SizedBox(width: 8),
            Text(
              AppLocalizations.of(context)!.surpassTitle,
              style: AppTypography.displayLargeMobile.copyWith(
                fontStyle: FontStyle.italic,
                color: AppColors.primaryFixed,
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          AppLocalizations.of(context)!.surpassSubtitle,
          style: AppTypography.headlineMedium.copyWith(color: AppColors.onSurface),
        ),
        Text(
          AppLocalizations.of(context)!.surpassTagline,
          style: AppTypography.bodyMedium.copyWith(
            color: AppColors.secondary.withOpacity(0.7),
          ),
        ),
      ],
    );
  }

  Widget _buildForm() {
    if (_selectedTab == 0) {
      return Form(
        key: _formKey,
        child: Column(
          children: [
            InputField(
              label: AppLocalizations.of(context)!.emailHint,
              hint: AppLocalizations.of(context)!.emailHint,
              controller: _emailController,
              validator: (value) => Validators.email(context, value),
              keyboardType: TextInputType.emailAddress,
              prefixIcon: const Icon(Icons.person_outline, color: AppColors.secondary),
            ),
            const SizedBox(height: 16),
            InputField(
              label: AppLocalizations.of(context)!.passwordHint,
              hint: AppLocalizations.of(context)!.passwordHint,
              controller: _passwordController,
              validator: (value) => Validators.password(context, value),
              obscureText: _obscurePassword,
              prefixIcon: const Icon(Icons.lock_outline, color: AppColors.secondary),
              suffixIcon: IconButton(
                icon: Icon(
                  _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                  color: AppColors.secondary,
                ),
                onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
              ),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: _showForgotPasswordModal,
                child: Text(
                  AppLocalizations.of(context)!.forgotPassword,
                  style: AppTypography.labelSmall.copyWith(
                    color: AppColors.primaryFixed.withOpacity(0.8),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    } else {
      return Form(
        key: _formKey,
        child: Column(
          children: [
            InputField(
              label: AppLocalizations.of(context)!.emailHint,
              hint: AppLocalizations.of(context)!.emailHint,
              controller: _emailController,
              validator: (value) => Validators.email(context, value),
              keyboardType: TextInputType.emailAddress,
              prefixIcon: const Icon(Icons.person_outline, color: AppColors.secondary),
            ),
            const SizedBox(height: 16),
            InputField(
              label: AppLocalizations.of(context)!.usernameHint,
              hint: AppLocalizations.of(context)!.usernameHint,
              controller: _usernameController,
              validator: _isUsernameTaken
                  ? (value) => 'Username already taken'
                  : (value) => Validators.username(context, value),
              onChanged: _onUsernameChanged,
              prefixIcon: const Icon(Icons.person_outline, color: AppColors.secondary),
              suffixIcon: _isCheckingUsername
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: Padding(
                        padding: EdgeInsets.all(12),
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    )
                  : _isUsernameTaken
                      ? const Icon(Icons.cancel, color: AppColors.error)
                      : _usernameController.text.length >= 3
                          ? const Icon(Icons.check_circle, color: AppColors.primaryFixed)
                          : null,
            ),
            const SizedBox(height: 16),
            InputField(
              label: AppLocalizations.of(context)!.passwordHint,
              hint: AppLocalizations.of(context)!.passwordHint,
              controller: _passwordController,
              validator: (value) => Validators.password(context, value),
              obscureText: _obscurePassword,
              prefixIcon: const Icon(Icons.lock_outline, color: AppColors.secondary),
              suffixIcon: IconButton(
                icon: Icon(
                  _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                  color: AppColors.secondary,
                ),
                onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
              ),
            ),
            const SizedBox(height: 8),
            _buildPasswordStrength(),
            const SizedBox(height: 16),
            InputField(
              label: AppLocalizations.of(context)!.confirmPasswordHint,
              hint: AppLocalizations.of(context)!.confirmPasswordHint,
              controller: _confirmPasswordController,
              validator: (value) => Validators.confirmPassword(context, value, _passwordController.text),
              obscureText: _obscureConfirmPassword,
              prefixIcon: const Icon(Icons.lock_outline, color: AppColors.secondary),
              suffixIcon: IconButton(
                icon: Icon(
                  _obscureConfirmPassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                  color: AppColors.secondary,
                ),
                onPressed: () => setState(() => _obscureConfirmPassword = !_obscureConfirmPassword),
              ),
            ),
          ],
        ),
      );
    }
  }

  Widget _buildPasswordStrength() {
    final password = _passwordController.text;
    final hasMinLength = password.length >= 8;
    final hasUpper = RegExp(r'[A-Z]').hasMatch(password);
    final hasLower = RegExp(r'[a-z]').hasMatch(password);
    final hasNumber = RegExp(r'[0-9]').hasMatch(password);

    final segments = [hasMinLength, hasUpper, hasLower, hasNumber];
    final strength = segments.where((s) => s).length;

    Color strengthColor;
    if (strength <= 1) {
      strengthColor = AppColors.error;
    } else if (strength <= 2) {
      strengthColor = Colors.orange;
    } else if (strength <= 3) {
      strengthColor = Colors.yellow;
    } else {
      strengthColor = AppColors.primaryFixed;
    }

    return Row(
      children: List.generate(4, (index) {
        return Expanded(
          child: Container(
            height: 4,
            margin: EdgeInsets.only(right: index < 3 ? 4 : 0),
            decoration: BoxDecoration(
              color: index < strength ? strengthColor : AppColors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildDivider() {
    return Row(
      children: [
        Expanded(child: Divider(color: AppColors.surfaceContainerHighest)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            AppLocalizations.of(context)!.orContinueWith,
            style: AppTypography.labelSmall.copyWith(
              color: AppColors.secondary.withOpacity(0.5),
              letterSpacing: 0.5,
            ),
          ),
        ),
        Expanded(child: Divider(color: AppColors.surfaceContainerHighest)),
      ],
    );
  }

  Widget _buildSocialButtons() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.g_translate, color: AppColors.onSurface),
            label: Text(
              AppLocalizations.of(context)!.google,
              style: AppTypography.labelBold.copyWith(color: AppColors.onSurface),
            ),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              ),
              side: const BorderSide(color: AppColors.surfaceContainerHighest),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.apple, color: AppColors.onSurface),
            label: Text(
              AppLocalizations.of(context)!.apple,
              style: AppTypography.labelBold.copyWith(color: AppColors.onSurface),
            ),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              ),
              side: const BorderSide(color: AppColors.surfaceContainerHighest),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFooter() {
    return Column(
      children: [
        Container(
          width: 48,
          height: 4,
          decoration: BoxDecoration(
            color: AppColors.primaryFixed.withOpacity(0.2),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          AppLocalizations.of(context)!.performanceText,
          style: AppTypography.labelSmall.copyWith(
            color: AppColors.secondary.withOpacity(0.4),
          ),
        ),
      ],
    );
  }
}
