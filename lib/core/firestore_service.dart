import 'package:cloud_firestore/cloud_firestore.dart';
import '../../features/dashboard/controllers/metrics_controller.dart';
import '../../features/nutrition/controllers/nutrition_controller.dart';
import '../../features/insights/controllers/insights_controller.dart';
import '../../features/social/controllers/social_controller.dart';
import '../../features/workout/controllers/workout_controller.dart';
import '../../shared/models/user_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  DocumentReference userDoc(String uid) => _db.collection('users').doc(uid);
  CollectionReference workoutsCol(String uid) => userDoc(uid).collection('workouts');
  DocumentReference metricsDoc(String uid) => userDoc(uid).collection('metrics').doc('daily');
  DocumentReference nutritionDoc(String uid, [String dateKey = 'daily']) =>
      userDoc(uid).collection('nutrition').doc(dateKey);
  DocumentReference insightsDoc(String uid) => userDoc(uid).collection('insights').doc('weekly');
  DocumentReference socialDoc(String uid) => userDoc(uid).collection('social').doc('data');
  CollectionReference chatSessionsCol(String uid) => userDoc(uid).collection('chatSessions');
  CollectionReference workoutTemplatesCol(String uid) => userDoc(uid).collection('workoutTemplates');
  DocumentReference skillProgressDoc(String uid, String skillId) =>
      userDoc(uid).collection('skillProgress').doc(skillId);

  // ── New: Ecosystem data ──────────────────────────────────────────────────
  /// Central daily stats document keyed by date string "YYYY-MM-DD".
  DocumentReference dailyStatsDoc(String uid, String dateKey) =>
      userDoc(uid).collection('daily_stats').doc(dateKey);

  /// US Navy measurement records collection.
  CollectionReference measurementsCol(String uid) =>
      userDoc(uid).collection('measurements');

  /// Hydration records keyed by date string "YYYY-MM-DD".
  DocumentReference hydrationDoc(String uid, [String dateKey = 'daily']) =>
      userDoc(uid).collection('hydration').doc(dateKey);

  Future<void> initUserDocument(String uid, UserModel user) async {
    await userDoc(uid).set({
      'email': user.email,
      'username': user.username,
      'displayName': user.displayName,
      'avatarUrl': user.avatarUrl,
      'isProfileCompleted': false,
      'biometrics': {
        'heightCm': user.biometrics.heightCm,
        'weightKg': user.biometrics.weightKg,
        'age': user.biometrics.age,
        'gender': user.biometrics.gender.name,
        if (user.biometrics.bodyFatPercentage != null)
          'bodyFatPercentage': user.biometrics.bodyFatPercentage,
        if (user.biometrics.muscleMassKg != null)
          'muscleMassKg': user.biometrics.muscleMassKg,
      },
      'trainingProfile': {
        'focus': user.trainingProfile.focus.name,
        'experienceYears': user.trainingProfile.experienceYears,
      },
      'targetSkills': user.targetSkills,
      'supplements': user.supplements,
      'createdAt': FieldValue.serverTimestamp(),
      'streakDays': user.streakDays,
      'level': user.level,
      'totalWorkouts': user.totalWorkouts,
      'aiChatCount': user.aiChatCount,
      'achievements': user.achievements.map((a) => a.toJson()).toList(),
    });

    // ── Mock data: Dashboard metrics ──────────────────────────────────────
    await metricsDoc(uid).set(DailyMetrics.zero().toJson());

    // ── Mock data: Nutrition ──────────────────────────────────────────────
    await nutritionDoc(uid).set(NutritionState.mock().toJson());

    // ── Mock data: Insights ───────────────────────────────────────────────
    await insightsDoc(uid).set(InsightsState.zero().toJson());

    // ── Mock data: Social ─────────────────────────────────────────────────
    await socialDoc(uid).set(SocialState.zero().toJson());

    // ── Mock data: Workouts ───────────────────────────────────────────────
    final mockWorkouts = WorkoutSessionState.mock().weeklyWorkouts;
    for (final w in mockWorkouts) {
      await workoutsCol(uid).doc(w.id).set(w.toJson());
    }

    // ── Mock data: Daily stats (today) ────────────────────────────────────
    final now = DateTime.now();
    final todayKey = '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
    await dailyStatsDoc(uid, todayKey).set({
      'dateKey': todayKey,
      'userId': uid,
      'caloriesConsumed': 1650,
      'proteinG': 145.0,
      'carbsG': 180.0,
      'fatG': 55.0,
      'waterLiters': 1.8,
      'caloriesBurned': 420,
      'activeMinutes': 55,
      'workoutCompleted': true,
      'calorieGoal': 2500,
    });

    // ── Mock data: Measurements ───────────────────────────────────────────
    final nowDt = DateTime.now();
    final mockMeasurements = _mockMeasurementMaps(uid, nowDt);
    for (final m in mockMeasurements) {
      await measurementsCol(uid).doc(m['id']).set(m);
    }
  }

  Future<void> writeDoc(DocumentReference doc, Map<String, dynamic> data) async {
    await doc.set(data, SetOptions(merge: true));
  }

  Future<Map<String, dynamic>?> readDoc(DocumentReference doc) async {
    final snapshot = await doc.get();
    return snapshot.data() as Map<String, dynamic>?;
  }

  Future<bool> isUsernameTaken(String username) async {
    final doc = await _db.collection('usernames').doc(username).get();
    return doc.exists;
  }

  Future<void> registerUsername(String username, String uid) async {
    await _db.collection('usernames').doc(username).set({'uid': uid});
  }

  // ── Mock Helpers ───────────────────────────────────────────────────────

  List<Map<String, dynamic>> _mockMeasurementMaps(String userId, DateTime now) {
    return [
      {
        'id': 'mock-m1',
        'userId': userId,
        'neckCm': 39.0,
        'waistCm': 84.0,
        'hipCm': null,
        'bodyFatPct': 18.2,
        'leanMassKg': 61.3,
        'fatMassKg': 13.7,
        'weightKgSnapshot': 75.0,
        'recordedAt': now.subtract(const Duration(days: 84)).toIso8601String(),
      },
      {
        'id': 'mock-m2',
        'userId': userId,
        'neckCm': 38.5,
        'waistCm': 82.0,
        'hipCm': null,
        'bodyFatPct': 17.1,
        'leanMassKg': 62.2,
        'fatMassKg': 12.8,
        'weightKgSnapshot': 75.0,
        'recordedAt': now.subtract(const Duration(days: 56)).toIso8601String(),
      },
      {
        'id': 'mock-m3',
        'userId': userId,
        'neckCm': 38.0,
        'waistCm': 80.5,
        'hipCm': null,
        'bodyFatPct': 16.3,
        'leanMassKg': 62.8,
        'fatMassKg': 12.2,
        'weightKgSnapshot': 75.0,
        'recordedAt': now.subtract(const Duration(days: 35)).toIso8601String(),
      },
      {
        'id': 'mock-m4',
        'userId': userId,
        'neckCm': 37.5,
        'waistCm': 79.0,
        'hipCm': null,
        'bodyFatPct': 15.5,
        'leanMassKg': 63.4,
        'fatMassKg': 11.6,
        'weightKgSnapshot': 75.0,
        'recordedAt': now.subtract(const Duration(days: 14)).toIso8601String(),
      },
      {
        'id': 'mock-m5',
        'userId': userId,
        'neckCm': 37.0,
        'waistCm': 78.0,
        'hipCm': null,
        'bodyFatPct': 14.8,
        'leanMassKg': 63.9,
        'fatMassKg': 11.1,
        'weightKgSnapshot': 75.0,
        'recordedAt': now.subtract(const Duration(days: 3)).toIso8601String(),
      },
    ];
  }
}
