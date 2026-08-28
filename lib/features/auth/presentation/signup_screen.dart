import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/typography.dart';
import '../../../core/constants/spacing.dart';
import '../../../core/utils/validators.dart';
import '../../../features/auth/controllers/auth_controller.dart';
import '../../../shared/models/user_model.dart';
import '../../../shared/widgets/input_field.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../../shared/widgets/toggle_switch.dart';
import '../../../l10n/app_localizations.dart';

class SignUpScreen extends ConsumerStatefulWidget {
  const SignUpScreen({super.key});

  @override
  ConsumerState<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends ConsumerState<SignUpScreen> {
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _isUsernameTaken = false;
  bool _isCheckingUsername = false;
  
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late final TextEditingController _usernameController;
  late final TextEditingController _confirmPasswordController;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _usernameController = TextEditingController();
    _confirmPasswordController = TextEditingController();

    _passwordController.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _usernameController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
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

  void _clearControllers() {
    _emailController.clear();
    _passwordController.clear();
    _usernameController.clear();
    _confirmPasswordController.clear();
    _formKey.currentState?.reset();
    setState(() {
      _isUsernameTaken = false;
      _isCheckingUsername = false;
    });
  }

  void _handleSignUp() async {
    if (!_formKey.currentState!.validate()) return;
    if (_isUsernameTaken || _isCheckingUsername) return;

    final authController = ref.read(authControllerProvider.notifier);
    final messenger = ScaffoldMessenger.of(context);

    final email = _emailController.text.trim();
    final username = _usernameController.text.trim();
    final password = _passwordController.text;

    _clearControllers();

    try {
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
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      InputField(
                        label: AppLocalizations.of(context)!.email,
                        hint: AppLocalizations.of(context)!.emailHint,
                        controller: _emailController,
                        validator: (value) => Validators.email(context, value),
                        keyboardType: TextInputType.emailAddress,
                        prefixIcon: const Icon(Icons.person_outline, color: AppColors.secondary),
                      ),
                      const SizedBox(height: 16),
                      InputField(
                        label: AppLocalizations.of(context)!.username,
                        hint: AppLocalizations.of(context)!.usernameHint,
                        controller: _usernameController,
                        validator: _isUsernameTaken
                            ? (value) => AppLocalizations.of(context)!.usernameInvalid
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
                        label: AppLocalizations.of(context)!.password,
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
                        label: AppLocalizations.of(context)!.confirmPassword,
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
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          ToggleSwitch(
                            value: true,
                            onChanged: (v) {},
                          ),
                          const SizedBox(width: 12),
                          Text(
                            AppLocalizations.of(context)!.rememberMe,
                            style: AppTypography.labelSmall.copyWith(color: AppColors.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                PrimaryButton(
                  label: AppLocalizations.of(context)!.createAccount,
                  onPressed: isLoading ? null : _handleSignUp,
                  isLoading: isLoading,
                ),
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
            const Icon(Icons.bolt, color: AppColors.primaryFixed, size: 32),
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
          AppLocalizations.of(context)!.createYourAccount,
          style: AppTypography.headlineMedium.copyWith(color: AppColors.onSurface),
        ),
        Text(
          AppLocalizations.of(context)!.startJourney,
          style: AppTypography.bodyMedium.copyWith(color: AppColors.secondary.withOpacity(0.7)),
        ),
      ],
    );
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
}
