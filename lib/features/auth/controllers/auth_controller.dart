import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart' as fb_auth;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers.dart';
import '../../../core/security/secure_storage_service.dart';
import '../../../features/dashboard/controllers/metrics_controller.dart';
import '../../../features/workout/controllers/workout_controller.dart';
import '../../../features/nutrition/controllers/nutrition_controller.dart';
import '../../../features/insights/controllers/insights_controller.dart';
import '../../../features/social/controllers/social_controller.dart';
import '../../../features/hydration/controllers/hydration_controller.dart';
import '../../../shared/models/user_model.dart';
import '../data/auth_repository.dart';

class AuthController extends StateNotifier<AsyncValue<UserModel?>> {
  final Ref _ref;
  final AuthRepository _repository;
  StreamSubscription<dynamic>? _authSubscription;

  AuthController(this._ref, this._repository) : super(const AsyncLoading()) {
    _listenToAuthChanges();
  }

  void _listenToAuthChanges() {
    _authSubscription = _repository.authStateChanges.listen((firebaseUser) async {
      if (firebaseUser == null) {
        state = const AsyncData(null);
        return;
      }
      try {
        final user = await _repository.getCurrentUser();
        if (user != null) {
          state = AsyncData(user);
          _loadLocaleFromFirestore(firebaseUser.uid);
        } else {
          final biometrics = await SecureStorageService.loadBiometricsFromStorage();
          final trainingProfile = await SecureStorageService.loadTrainingProfileFromStorage();
          state = AsyncData(_fallbackUser(firebaseUser).copyWith(
            biometrics: biometrics,
            trainingProfile: trainingProfile,
          ));
        }
      } catch (e) {
        final biometrics = await SecureStorageService.loadBiometricsFromStorage();
        final trainingProfile = await SecureStorageService.loadTrainingProfileFromStorage();
        state = AsyncData(_fallbackUser(firebaseUser).copyWith(
          biometrics: biometrics,
          trainingProfile: trainingProfile,
        ));
      }
    });
  }

  void _loadLocaleFromFirestore(String uid) async {
    try {
      final firestore = _ref.read(firestoreServiceProvider);
      final storage = _ref.read(secureStorageServiceProvider);
      final userData = await firestore.readDoc(firestore.userDoc(uid));
      if (userData != null && userData['locale'] != null) {
        final localeCode = userData['locale'] as String;
        _ref.read(localeProvider.notifier).state = Locale(localeCode);
        storage.write(SecureStorageService.selectedLocale, localeCode);
      }
    } catch (_) {}
  }

  UserModel _fallbackUser(fb_auth.User firebaseUser) {
    return UserModel(
      id: firebaseUser.uid,
      email: firebaseUser.email ?? '',
      username: firebaseUser.displayName?.isNotEmpty == true
          ? firebaseUser.displayName!
          : 'user',
      displayName: firebaseUser.displayName?.isNotEmpty == true
          ? firebaseUser.displayName!
          : 'User',
      biometrics: const BiometricModel(
        heightCm: 0,
        weightKg: 0,
        age: 0,
        gender: Gender.other,
      ),
      trainingProfile: const TrainingProfileModel(
        focus: TrainingFocus.hybrid,
        experienceYears: 0,
      ),
      createdAt: DateTime.now(),
    );
  }

  void _invalidateAllProviders() {
    _ref.invalidate(metricsControllerProvider);
    _ref.invalidate(workoutControllerProvider);
    _ref.invalidate(nutritionControllerProvider);
    _ref.invalidate(insightsControllerProvider);
    _ref.invalidate(socialControllerProvider);
    _ref.invalidate(hydrationControllerProvider);
  }

  Future<void> signIn({required String email, required String password}) async {
    state = const AsyncLoading();
    try {
      final result = await _repository.signIn(email, password);
      _invalidateAllProviders();
      state = AsyncData(result.user);
      _loadLocaleFromFirestore(result.user.id);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
      rethrow;
    }
  }

  Future<void> signUp({required UserModel user, required String password}) async {
    state = const AsyncLoading();
    try {
      final result = await _repository.signUp(user, password);
      _invalidateAllProviders();
      state = AsyncData(result.user);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
      rethrow;
    }
  }

  Future<void> signOut() async {
    state = const AsyncLoading();
    try {
      await _repository.signOut();
      _invalidateAllProviders();
      // Clear all local Hive data to prevent cross-user data leaks
      final hive = _ref.read(hiveServiceProvider);
      await hive.clear();
      state = const AsyncData(null);
      _ref.read(localeProvider.notifier).state = const Locale('en');
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }

  Future<void> updateProfile(UserModel user) async {
    try {
      await _repository.updateProfile(user);
      state = AsyncData(user);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
      rethrow;
    }
  }

  Future<void> forgotPassword({required String email}) async {
    await _repository.sendPasswordResetEmail(email);
  }

  Future<void> devLogin() async {
    final biometrics = await SecureStorageService.loadBiometricsFromStorage();
    final trainingProfile = await SecureStorageService.loadTrainingProfileFromStorage();

    final devUser = UserModel(
      id: 'dev-local',
      email: 'dev@test.com',
      username: 'devuser',
      displayName: 'Dev User',
      biometrics: biometrics,
      trainingProfile: trainingProfile,
      createdAt: DateTime(2026),
    );

    state = AsyncData(devUser);

    _repository.devBypassSignIn().then((result) {
      state = AsyncData(result.user);
      _invalidateAllProviders();
      _loadLocaleFromFirestore(result.user.id);
    }).catchError((_) {});
  }

  Future<bool> checkUsername(String username) async {
    return _repository.isUsernameTaken(username);
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    super.dispose();
  }
}

final authControllerProvider =
    StateNotifierProvider<AuthController, AsyncValue<UserModel?>>((ref) {
  final repository = ref.read(authRepositoryProvider);
  return AuthController(ref, repository);
});

final currentUserIdProvider = Provider<String?>((ref) {
  return ref.watch(authControllerProvider).valueOrNull?.id;
});
