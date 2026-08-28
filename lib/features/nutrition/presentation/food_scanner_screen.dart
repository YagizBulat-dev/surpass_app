import 'dart:async';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:camera/camera.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/typography.dart';
import '../../../core/constants/spacing.dart';
import '../../../core/providers.dart';
import '../../../features/ai_coach/data/ai_service.dart';
import '../../../features/auth/controllers/auth_controller.dart';
import '../../../features/auth/data/auth_repository.dart';
import '../../../shared/models/meal_model.dart';
import '../../../shared/models/macro_model.dart';
import '../../../l10n/app_localizations.dart';

class FoodScannerScreen extends ConsumerStatefulWidget {
  const FoodScannerScreen({super.key});

  @override
  ConsumerState<FoodScannerScreen> createState() => _FoodScannerScreenState();
}

class _FoodScannerScreenState extends ConsumerState<FoodScannerScreen>
    with SingleTickerProviderStateMixin {
  bool _isAnalyzing = false;
  String? _errorMessage;
  late AnimationController _scanController;
  late Animation<double> _scanAnimation;
  CameraController? _cameraController;
  bool _isCameraInitialized = false;

  @override
  void initState() {
    super.initState();
    _scanController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    _scanAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _scanController, curve: Curves.easeInOut),
    );
    _initCamera();
  }

  Future<void> _initCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) return;

      final camera = cameras.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.back,
        orElse: () => cameras.first,
      );

      _cameraController = CameraController(
        camera,
        ResolutionPreset.high,
        enableAudio: false,
      );

      await _cameraController!.initialize();
      if (mounted) {
        setState(() => _isCameraInitialized = true);
      }
    } catch (e) {
      debugPrint('Camera init error: $e');
    }
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    _scanController.dispose();
    super.dispose();
  }

  Future<void> _takePhotoAndAnalyze() async {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      return;
    }
    if (_isAnalyzing) return;

    setState(() {
      _isAnalyzing = true;
      _errorMessage = null;
    });
    _scanController.repeat(reverse: true);

    try {
      final XFile photo = await _cameraController!.takePicture();
      final Uint8List imageBytes = await photo.readAsBytes();

      final aiService = ref.read(aiServiceProvider);
      final currentUser = ref.read(currentUserIdProvider);

      if (currentUser == null) {
        throw Exception('User not logged in');
      }

      // Get user profile for context
      final authRepository = ref.read(authRepositoryProvider);
      final userProfile = await authRepository.getCurrentUser();

      if (userProfile == null) {
        throw Exception('User profile not found');
      }

      final result = await aiService.analyzeFoodImage(
        imageBytes: imageBytes,
        age: userProfile.biometrics.age,
        weightKg: userProfile.biometrics.weightKg,
        heightCm: userProfile.biometrics.heightCm,
        gender: userProfile.biometrics.gender.name,
        focus: userProfile.trainingProfile.focus.name,
        experience: userProfile.trainingProfile.experienceYears.toString(),
        supplements: userProfile.supplements,
      );

      if (!mounted) return;

      _scanController.stop();
      _scanController.reset();

      // Convert AI result to MealModel and navigate
      final meal = _parseMealResult(result);
      if (meal != null) {
        context.push('/nutrition/meal-detail', extra: meal);
      } else {
        setState(() {
          _isAnalyzing = false;
          _errorMessage = 'Failed to analyze meal. Please try again.';
        });
      }
    } catch (e) {
      debugPrint('Photo analysis error: $e');
      if (!mounted) return;
      _scanController.stop();
      _scanController.reset();
      setState(() {
        _isAnalyzing = false;
        _errorMessage = 'Analysis failed. Please try again.';
      });
    }
  }

  MealModel? _parseMealResult(Map<String, dynamic> result) {
    try {
      final name = result['mealName'] as String? ?? 'Scanned Meal';
      final calories = (result['estimatedCalories'] as num?)?.toInt() ?? 0;
      final macros = result['macros'] as Map<String, dynamic>?;
      final protein = (macros?['protein'] as num?)?.toDouble() ?? 0.0;
      final carbs = (macros?['carbs'] as num?)?.toDouble() ?? 0.0;
      final fat = (macros?['fat'] as num?)?.toDouble() ?? 0.0;
      final mealTypeStr = result['mealType'] as String?;
      final ingredientsJson = result['ingredients'] as List<dynamic>?;

      final ingredients = ingredientsJson?.map((item) {
            return IngredientModel(
              name: item['name'] as String? ?? '',
              quantity: (item['quantity'] as num?)?.toDouble() ?? 0.0,
              unit: item['unit'] as String? ?? 'g',
              macros: MacroModel(
                protein: (item['macros']?['protein'] as num?)?.toDouble() ?? 0.0,
                carbs: (item['macros']?['carbs'] as num?)?.toDouble() ?? 0.0,
                fat: (item['macros']?['fat'] as num?)?.toDouble() ?? 0.0,
              ),
            );
          }).toList() ??
          <IngredientModel>[];

      return MealModel.create(
        name: name,
        type: _parseMealType(mealTypeStr),
        macros: MacroModel(protein: protein, carbs: carbs, fat: fat),
        calories: calories,
        ingredients: ingredients,
      );
    } catch (e) {
      debugPrint('Parse meal result error: $e');
      return null;
    }
  }

  MealType _parseMealType(String? type) {
    switch (type) {
      case 'breakfast':
        return MealType.breakfast;
      case 'lunch':
        return MealType.lunch;
      case 'dinner':
        return MealType.dinner;
      case 'snack':
        return MealType.snack;
      default:
        return _guessMealType();
    }
  }

  MealType _guessMealType() {
    final hour = DateTime.now().hour;
    if (hour < 11) return MealType.breakfast;
    if (hour < 16) return MealType.lunch;
    if (hour < 21) return MealType.dinner;
    return MealType.snack;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          if (_isCameraInitialized && _cameraController != null)
            CameraPreview(_cameraController!)
          else
            Container(
              color: AppColors.surfaceContainerLowest,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.camera_alt_outlined,
                      size: 80,
                      color: AppColors.onSurfaceVariant.withOpacity(0.3),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      AppLocalizations.of(context)!.cameraPreview,
                      style: AppTypography.bodyLarge.copyWith(
                        color: AppColors.onSurfaceVariant.withOpacity(0.3),
                      ),
                    ),
                  ],
                ),
              ),
            ),

          // Scan overlay
          if (_isAnalyzing) ...[
            AnimatedBuilder(
              animation: _scanAnimation,
              builder: (context, child) {
                return Positioned(
                  top: MediaQuery.of(context).size.height * _scanAnimation.value,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 2,
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primaryFixed.withOpacity(0.6),
                          blurRadius: 20,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: Container(color: AppColors.primaryFixed),
                  ),
                );
              },
            ),
          ],

          // Corner guides
          ..._buildCornerGuides(),

          // Top bar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.7),
                    Colors.transparent,
                  ],
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.marginMobile),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () => context.pop(),
                      icon: const Icon(Icons.arrow_back_ios,
                          color: AppColors.onSurface),
                    ),
                    Text(
                      AppLocalizations.of(context)!.aiFoodScanner,
                      style: AppTypography.labelBold.copyWith(
                        color: AppColors.onSurface,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
              ),
            ),
          ),

          // Analyzing overlay
          if (_isAnalyzing)
            Center(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                decoration: BoxDecoration(
                  color: AppColors.surface.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                  border: Border.all(color: AppColors.primaryFixed),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primaryFixed.withOpacity(0.3),
                      blurRadius: 20,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.primaryFixed,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      AppLocalizations.of(context)!.analyzingMeal,
                      style: AppTypography.headlineSmall.copyWith(
                        fontSize: 14,
                        color: AppColors.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
            ),

          // Bottom controls
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).padding.bottom + 20,
                left: AppSpacing.marginMobile,
                right: AppSpacing.marginMobile,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Colors.black.withOpacity(0.7),
                    Colors.transparent,
                  ],
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_errorMessage != null)
                    Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        color: AppColors.errorContainer.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                        border: Border.all(color: AppColors.error),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.error_outline,
                              color: AppColors.onError, size: 20),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              _errorMessage!,
                              style: AppTypography.labelSmall.copyWith(
                                color: AppColors.onError,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildControlButton(
                        Icons.photo_library_outlined,
                        AppLocalizations.of(context)!.gallery,
                        onTap: () {
                          // TODO: Implement gallery picker
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                  'Gallery picker not implemented yet. Use camera.'),
                              backgroundColor: AppColors.primaryFixed,
                            ),
                          );
                        },
                      ),
                      GestureDetector(
                        onTap: _isAnalyzing ? null : _takePhotoAndAnalyze,
                        child: Container(
                          width: 72,
                          height: 72,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.primaryFixed,
                              width: 4,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primaryFixed.withOpacity(0.3),
                                blurRadius: 15,
                              ),
                            ],
                          ),
                          child: Container(
                            margin: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.primaryFixed,
                            ),
                            child: const Icon(
                              Icons.camera_alt,
                              color: AppColors.onPrimaryFixed,
                              size: 32,
                            ),
                          ),
                        ),
                      ),
                      _buildControlButton(
                        Icons.flash_auto,
                        AppLocalizations.of(context)!.flash,
                        onTap: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlButton(IconData icon, String label,
      {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: AppColors.onSurface, size: 28),
          const SizedBox(height: 4),
          Text(
            label,
            style: AppTypography.labelSmall.copyWith(color: AppColors.onSurface),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildCornerGuides() {
    const size = 40.0;
    const thickness = 3.0;
    final color = AppColors.primaryFixed.withOpacity(0.6);

    return [
      // Top-left
      Positioned(
        top: MediaQuery.of(context).size.height * 0.2,
        left: 30,
        child: CustomPaint(
          size: const Size(size, size),
          painter: _CornerPainter(color, thickness, false, false),
        ),
      ),
      // Top-right
      Positioned(
        top: MediaQuery.of(context).size.height * 0.2,
        right: 30,
        child: CustomPaint(
          size: const Size(size, size),
          painter: _CornerPainter(color, thickness, true, false),
        ),
      ),
      // Bottom-left
      Positioned(
        bottom: MediaQuery.of(context).size.height * 0.25,
        left: 30,
        child: CustomPaint(
          size: const Size(size, size),
          painter: _CornerPainter(color, thickness, false, true),
        ),
      ),
      // Bottom-right
      Positioned(
        bottom: MediaQuery.of(context).size.height * 0.25,
        right: 30,
        child: CustomPaint(
          size: const Size(size, size),
          painter: _CornerPainter(color, thickness, true, true),
        ),
      ),
    ];
  }
}

class _CornerPainter extends CustomPainter {
  final Color color;
  final double thickness;
  final bool isRight;
  final bool isBottom;

  _CornerPainter(this.color, this.thickness, this.isRight, this.isBottom);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = thickness
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();
    if (!isRight && !isBottom) {
      path.moveTo(0, size.height * 0.5);
      path.lineTo(0, 0);
      path.lineTo(size.width * 0.5, 0);
    } else if (isRight && !isBottom) {
      path.moveTo(size.width * 0.5, 0);
      path.lineTo(size.width, 0);
      path.lineTo(size.width, size.height * 0.5);
    } else if (!isRight && isBottom) {
      path.moveTo(0, size.height * 0.5);
      path.lineTo(0, size.height);
      path.lineTo(size.width * 0.5, size.height);
    } else {
      path.moveTo(size.width * 0.5, size.height);
      path.lineTo(size.width, size.height);
      path.lineTo(size.width, size.height * 0.5);
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
