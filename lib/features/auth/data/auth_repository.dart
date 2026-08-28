import 'package:firebase_auth/firebase_auth.dart' as fb_auth;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/firestore_service.dart';
import '../../../core/providers.dart';
import '../../../core/security/secure_storage_service.dart';
import '../../../shared/models/user_model.dart';
import '../../../shared/models/achievement_model.dart';

abstract class AuthRepository {
  Future<AuthResult> signIn(String email, String password);
  Future<AuthResult> signUp(UserModel user, String password);
  Future<void> signOut();
  Future<UserModel?> getCurrentUser();
  Future<void> updateProfile(UserModel user);
  Stream<fb_auth.User?> get authStateChanges;
  Future<void> sendPasswordResetEmail(String email);
  Future<AuthResult> devBypassSignIn();
  Future<bool> isUsernameTaken(String username);
}

class AuthResult {
  final UserModel user;

  AuthResult({required this.user});
}

class FirebaseAuthRepository implements AuthRepository {
  final fb_auth.FirebaseAuth _auth = fb_auth.FirebaseAuth.instance;
  final FirestoreService _firestore;

  FirebaseAuthRepository(this._firestore);

  fb_auth.User? get _firebaseUser => _auth.currentUser;

  @override
  Stream<fb_auth.User?> get authStateChanges => _auth.authStateChanges();

  @override
  Future<AuthResult> signIn(String email, String password) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    final firebaseUser = credential.user;
    if (firebaseUser == null) {
      throw Exception('Sign in failed: no user returned.');
    }

    final userData = await _firestore.readDoc(_firestore.userDoc(firebaseUser.uid));
    if (userData == null) {
      throw Exception('User document not found in Firestore.');
    }

    final user = _userFromFirestore(firebaseUser.uid, userData);
    return AuthResult(user: user);
  }

  @override
  Future<AuthResult> signUp(UserModel user, String password) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: user.email,
      password: password,
    );

    final firebaseUser = credential.user;
    if (firebaseUser == null) {
      throw Exception('Sign up failed: no user returned.');
    }

    await _firestore.initUserDocument(firebaseUser.uid, user);
    await _firestore.registerUsername(user.username, firebaseUser.uid);
    final newUser = user.copyWith(id: firebaseUser.uid);
    return AuthResult(user: newUser);
  }

  @override
  Future<void> signOut() async {
    await _auth.signOut();
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    final firebaseUser = _firebaseUser;
    if (firebaseUser == null) return null;

    final userData = await _firestore.readDoc(_firestore.userDoc(firebaseUser.uid));
    if (userData == null) return null;

    return _userFromFirestore(firebaseUser.uid, userData);
  }

  @override
  Future<void> updateProfile(UserModel user) async {
    await _firestore.writeDoc(_firestore.userDoc(user.id), {
      'displayName': user.displayName,
      'username': user.username,
      'avatarUrl': user.avatarUrl,
      'isProfileCompleted': user.isProfileCompleted,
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
      'streakDays': user.streakDays,
      'level': user.level,
      'totalWorkouts': user.totalWorkouts,
    });
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  @override
  Future<AuthResult> devBypassSignIn() async {
    const devEmail = 'dev@test.com';
    const devPassword = 'DevUser123!';

    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: devEmail,
        password: devPassword,
      );

      final firebaseUser = credential.user;
      if (firebaseUser == null) {
        throw Exception('Dev sign in failed: no user returned.');
      }

      final userData = await _firestore.readDoc(_firestore.userDoc(firebaseUser.uid));
      if (userData != null) {
        final user = _userFromFirestore(firebaseUser.uid, userData);
        return AuthResult(user: user);
      }

      final biometrics = await SecureStorageService.loadBiometricsFromStorage();
      final trainingProfile = await SecureStorageService.loadTrainingProfileFromStorage();

      final devUser = UserModel(
        id: firebaseUser.uid,
        email: devEmail,
        username: 'devuser',
        displayName: 'Dev User',
        biometrics: biometrics,
        trainingProfile: trainingProfile,
        createdAt: DateTime.now(),
      );

      await _firestore.initUserDocument(firebaseUser.uid, devUser);
      return AuthResult(user: devUser);
    } on fb_auth.FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found' || e.code == 'invalid-credential' || e.code == 'invalid-email') {
        final credential = await _auth.createUserWithEmailAndPassword(
          email: devEmail,
          password: devPassword,
        );

        final firebaseUser = credential.user;
        if (firebaseUser == null) {
          throw Exception('Dev sign up failed: no user returned.');
        }

        final biometrics = await SecureStorageService.loadBiometricsFromStorage();
        final trainingProfile = await SecureStorageService.loadTrainingProfileFromStorage();

        final devUser = UserModel(
          id: firebaseUser.uid,
          email: devEmail,
          username: 'devuser',
          displayName: 'Dev User',
          biometrics: biometrics,
          trainingProfile: trainingProfile,
          createdAt: DateTime.now(),
        );

        await _firestore.initUserDocument(firebaseUser.uid, devUser);
        return AuthResult(user: devUser);
      }
      rethrow;
    }
  }

  @override
  Future<bool> isUsernameTaken(String username) async {
    return _firestore.isUsernameTaken(username);
  }

  UserModel _userFromFirestore(String uid, Map<String, dynamic> data) {
    final biometrics = data['biometrics'] as Map<String, dynamic>? ?? {};
    final trainingProfile = data['trainingProfile'] as Map<String, dynamic>? ?? {};
    final achievementsData = data['achievements'] as List<dynamic>? ?? [];

    return UserModel(
      id: uid,
      email: data['email'] ?? '',
      username: data['username'] ?? '',
      displayName: data['displayName'] ?? '',
      avatarUrl: data['avatarUrl'],
      biometrics: BiometricModel(
        heightCm: (biometrics['heightCm'] ?? 0).toDouble(),
        weightKg: (biometrics['weightKg'] ?? 0).toDouble(),
        age: biometrics['age'] ?? 0,
        gender: Gender.values.firstWhere(
          (g) => g.name == biometrics['gender'],
          orElse: () => Gender.other,
        ),
        bodyFatPercentage: biometrics['bodyFatPercentage']?.toDouble(),
        muscleMassKg: biometrics['muscleMassKg']?.toDouble(),
      ),
      trainingProfile: TrainingProfileModel(
        focus: TrainingFocus.values.firstWhere(
          (f) => f.name == trainingProfile['focus'],
          orElse: () => TrainingFocus.hybrid,
        ),
        experienceYears: trainingProfile['experienceYears'] ?? 0,
      ),
      targetSkills: List<String>.from(data['targetSkills'] ?? []),
      supplements: List<String>.from(data['supplements'] ?? []),
      createdAt: data['createdAt'] != null
          ? (data['createdAt'] as dynamic).toDate()
          : DateTime.now(),
      streakDays: data['streakDays'] ?? 0,
      level: data['level'] ?? 1,
      totalWorkouts: data['totalWorkouts'] ?? 0,
      aiChatCount: data['aiChatCount'] ?? 0,
      achievements: achievementsData
          .map((a) => AchievementModel.fromJson(a as Map<String, dynamic>))
          .toList(),
      isProfileCompleted: data['isProfileCompleted'] ?? false,
    );
  }
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final firestore = ref.read(firestoreServiceProvider);
  return FirebaseAuthRepository(firestore);
});
