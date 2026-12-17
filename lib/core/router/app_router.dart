import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb_auth;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/controllers/auth_controller.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/signup_screen.dart';
import '../../features/onboarding/presentation/biometrics_screen.dart';
import '../../features/onboarding/presentation/edit_biometrics_screen.dart';
import '../../features/onboarding/presentation/edit_training_profile_screen.dart';
import '../../features/onboarding/presentation/training_profile_screen.dart';
import '../../features/onboarding/presentation/unlock_goals_screen.dart';
import '../../features/dashboard/presentation/dashboard_screen.dart';
import '../../features/nutrition/presentation/nutrition_screen.dart';
import '../../features/nutrition/presentation/food_scanner_screen.dart';
import '../../features/nutrition/presentation/meal_detail_screen.dart';
import '../../features/workout/presentation/workout_hub_screen.dart';
import '../../features/workout/presentation/active_workout_screen.dart';
import '../../features/workout/presentation/exercise_detail_screen.dart';
import '../../features/workout/presentation/add_workout_screen.dart';
import '../../shared/models/workout_model.dart';
import '../../features/insights/presentation/insights_screen.dart';
import '../../features/insights/presentation/body_analytics_screen.dart';
import '../../features/ai_coach/presentation/ai_coach_chat_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/settings/presentation/privacy_policy_screen.dart';
import '../../features/settings/presentation/help_support_screen.dart';
import '../../features/settings/presentation/about_app_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';
import '../../features/profile/presentation/measurement_screen.dart';
import '../../features/profile/presentation/athlete_profile_screen.dart';
import '../../features/workout/presentation/skill_tree_screen.dart';
import '../../features/social/presentation/social_screen.dart';
import '../../shared/widgets/main_shell.dart';
import '../../shared/models/meal_model.dart';

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen((_) => notifyListeners());
  }
  late final StreamSubscription<dynamic> _subscription;
  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

final goRouterProvider = Provider<GoRouter>((ref) {
  final authStateChanges = fb_auth.FirebaseAuth.instance.authStateChanges();
  final refreshNotifier = GoRouterRefreshStream(authStateChanges);

  return GoRouter(
    initialLocation: '/login',
    refreshListenable: refreshNotifier,
    debugLogDiagnostics: false,
    redirect: (context, state) {
      final authState = ref.read(authControllerProvider);
      final user = authState.valueOrNull;
      final isLoggedIn = user != null;
      final location = state.matchedLocation;
      final isAuthRoute = location == '/login' || location == '/signup';

      if (!isLoggedIn && !isAuthRoute) {
        return '/login';
      }
      if (isLoggedIn && isAuthRoute) {
        return user.isProfileCompleted ? '/dashboard' : '/onboarding/biometrics';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignUpScreen(),
      ),
      GoRoute(
        path: '/onboarding/biometrics',
        builder: (context, state) => const BiometricsScreen(),
      ),
      GoRoute(
        path: '/onboarding/training-profile',
        builder: (context, state) => const TrainingProfileScreen(),
      ),
      GoRoute(
        path: '/onboarding/unlock-goals',
        builder: (context, state) => const UnlockGoalsScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) => MainShell(child: child),
        routes: [
          GoRoute(
            path: '/dashboard',
            builder: (context, state) => const DashboardScreen(),
          ),
          GoRoute(
            path: '/workout',
            builder: (context, state) => const WorkoutHubScreen(),
          ),
          GoRoute(
            path: '/insights',
            builder: (context, state) => const InsightsScreen(),
          ),
          GoRoute(
            path: '/nutrition',
            builder: (context, state) => const NutritionScreen(),
          ),
          GoRoute(
            path: '/social',
            builder: (context, state) => const SocialScreen(),
          ),
          GoRoute(
            path: '/profile',
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/nutrition/scan',
        builder: (context, state) => const FoodScannerScreen(),
      ),
      GoRoute(
        path: '/nutrition/meal-detail',
        builder: (context, state) => MealDetailScreen(meal: state.extra as MealModel?),
      ),
      GoRoute(
        path: '/workout/active',
        builder: (context, state) => const ActiveWorkoutScreen(),
      ),
      GoRoute(
        path: '/workout/add',
        builder: (context, state) => const AddWorkoutScreen(),
      ),
      GoRoute(
        path: '/workout/exercise/:id',
        builder: (context, state) => ExerciseDetailScreen(
          exerciseId: state.pathParameters['id'] ?? '',
          exercise: state.extra as ExerciseModel?,
        ),
      ),
      GoRoute(
        path: '/ai-coach',
        builder: (context, state) => const AICoachChatScreen(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/privacy-policy',
        builder: (context, state) => const PrivacyPolicyScreen(),
      ),
      GoRoute(
        path: '/help-support',
        builder: (context, state) => const HelpSupportScreen(),
      ),
      GoRoute(
        path: '/about-app',
        builder: (context, state) => const AboutAppScreen(),
      ),
      GoRoute(
        path: '/athlete-profile',
        builder: (context, state) => const AthleteProfileScreen(),
      ),
      GoRoute(
        path: '/skill-tree/:skillId',
        builder: (context, state) => SkillTreeScreen(
          skillId: state.pathParameters['skillId'],
        ),
      ),
      GoRoute(
        path: '/skill-tree',
        builder: (context, state) => const SkillTreeScreen(),
      ),
      GoRoute(
        path: '/body-analytics',
        builder: (context, state) => const BodyAnalyticsScreen(),
      ),
      GoRoute(
        path: '/edit-biometrics',
        builder: (context, state) => const EditBiometricsScreen(),
      ),
      GoRoute(
        path: '/edit-training-profile',
        builder: (context, state) => const EditTrainingProfileScreen(),
      ),
      GoRoute(
        path: '/measurement',
        builder: (context, state) => const MeasurementScreen(),
      ),
    ],
  );
});
