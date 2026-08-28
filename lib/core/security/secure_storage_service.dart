import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../shared/models/user_model.dart';

class SecureStorageService {
  static const FlutterSecureStorage _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  );

  // Keys
  static const String onboardingComplete = 'onboarding_complete';
  static const String selectedGender = 'selected_gender';
  static const String selectedAge = 'selected_age';
  static const String selectedHeight = 'selected_height';
  static const String selectedWeight = 'selected_weight';
  static const String selectedTrainingFocus = 'selected_training_focus';
  static const String selectedExperienceYears = 'selected_experience_years';
  static const String selectedTargetSkills = 'selected_target_skills';
  static const String selectedSupplements = 'selected_supplements';
  static const String selectedLocale = 'selected_locale';

  static String userKey(String userId, String key) => '${key}_$userId';

  static Future<BiometricModel> loadBiometricsFromStorage() async {
    final ageStr = await _storage.read(key: selectedAge);
    final heightStr = await _storage.read(key: selectedHeight);
    final weightStr = await _storage.read(key: selectedWeight);
    final genderStr = await _storage.read(key: selectedGender);
    final bodyFatStr = await _storage.read(key: 'selectedBodyFat');
    final muscleMassStr = await _storage.read(key: 'selectedMuscleMass');

    return BiometricModel(
      heightCm: double.tryParse(heightStr ?? '') ?? 0,
      weightKg: double.tryParse(weightStr ?? '') ?? 0,
      age: int.tryParse(ageStr ?? '') ?? 0,
      gender: Gender.values.firstWhere(
        (g) => g.name == genderStr,
        orElse: () => Gender.other,
      ),
      bodyFatPercentage: double.tryParse(bodyFatStr ?? ''),
      muscleMassKg: double.tryParse(muscleMassStr ?? ''),
    );
  }

  static Future<TrainingProfileModel> loadTrainingProfileFromStorage() async {
    final focusStr = await _storage.read(key: selectedTrainingFocus);
    final expStr = await _storage.read(key: selectedExperienceYears);

    return TrainingProfileModel(
      focus: TrainingFocus.values.firstWhere(
        (f) => f.name == focusStr,
        orElse: () => TrainingFocus.hybrid,
      ),
      experienceYears: int.tryParse(expStr ?? '') ?? 0,
    );
  }

  static Future<String> loadLocaleFromStorage() async {
    final locale = await _storage.read(key: selectedLocale);
    return locale ?? 'tr';
  }

  Future<void> write(String key, String value) async {
    await _storage.write(key: key, value: value);
  }

  Future<String?> read(String key) async {
    return await _storage.read(key: key);
  }

  Future<void> delete(String key) async {
    await _storage.delete(key: key);
  }

  Future<void> deleteAll() async {
    await _storage.deleteAll();
  }

  Future<bool> containsKey(String key) async {
    return await _storage.containsKey(key: key);
  }
}
