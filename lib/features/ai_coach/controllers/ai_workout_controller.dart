import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers.dart';
import '../../../features/auth/controllers/auth_controller.dart';
import '../../../shared/models/ai_workout_model.dart';
import '../../../shared/models/chat_session_model.dart';
import '../data/ai_service.dart';

class AiWorkoutState {
  final AiWorkoutModel? workout;
  final bool isLoading;
  final String? errorMessage;
  final List<Map<String, String>> chatHistory;
  final List<ChatSessionModel> sessions;
  final String? activeSessionId;

  const AiWorkoutState({
    this.workout,
    this.isLoading = false,
    this.errorMessage,
    this.chatHistory = const [],
    this.sessions = const [],
    this.activeSessionId,
  });

  factory AiWorkoutState.empty() => const AiWorkoutState();

  AiWorkoutState copyWith({
    AiWorkoutModel? workout,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
    bool clearWorkout = false,
    List<Map<String, String>>? chatHistory,
    List<ChatSessionModel>? sessions,
    String? activeSessionId,
    bool clearActiveSession = false,
  }) {
    return AiWorkoutState(
      workout: clearWorkout ? null : (workout ?? this.workout),
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      chatHistory: chatHistory ?? this.chatHistory,
      sessions: sessions ?? this.sessions,
      activeSessionId: clearActiveSession ? null : (activeSessionId ?? this.activeSessionId),
    );
  }

  bool get hasWorkout => workout != null;

  ChatSessionModel? get activeSession {
    if (activeSessionId == null) return null;
    try {
      return sessions.firstWhere((s) => s.id == activeSessionId);
    } catch (_) {
      return null;
    }
  }
}

class AiWorkoutController extends StateNotifier<AiWorkoutState> {
  final AiService _aiService;
  final Ref _ref;

  AiWorkoutController(this._aiService, this._ref) : super(AiWorkoutState.empty()) {
    _loadSessions();
  }

  Future<void> _loadSessions() async {
    final userId = _ref.read(currentUserIdProvider);
    if (userId == null) return;

    try {
      final firestore = _ref.read(firestoreServiceProvider);
      final snapshot = await firestore.chatSessionsCol(userId)
          .orderBy('createdAt', descending: true)
          .get();

      final sessions = snapshot.docs
          .map((doc) => ChatSessionModel.fromJson(doc.data() as Map<String, dynamic>))
          .toList();

      state = state.copyWith(sessions: sessions);
    } catch (e) {
      debugPrint('[AiWorkoutController] Error loading sessions: $e');
    }
  }

  Future<void> _saveSession(ChatSessionModel session) async {
    final userId = _ref.read(currentUserIdProvider);
    if (userId == null) return;

    try {
      final firestore = _ref.read(firestoreServiceProvider);
      await firestore.chatSessionsCol(userId).doc(session.id).set(session.toJson());
    } catch (e) {
      debugPrint('[AiWorkoutController] Error saving session: $e');
    }
  }

  Future<void> _deleteSessionFromFirestore(String sessionId) async {
    final userId = _ref.read(currentUserIdProvider);
    if (userId == null) return;

    try {
      final firestore = _ref.read(firestoreServiceProvider);
      await firestore.chatSessionsCol(userId).doc(sessionId).delete();
    } catch (e) {
      debugPrint('[AiWorkoutController] Error deleting session: $e');
    }
  }

  void startNewSession() {
    final newSession = ChatSessionModel.create();
    state = state.copyWith(
      chatHistory: [],
      activeSessionId: newSession.id,
    );
    _saveSession(newSession);
    state = state.copyWith(sessions: [newSession, ...state.sessions]);
  }

  void switchSession(String sessionId) {
    final session = state.sessions.firstWhere((s) => s.id == sessionId);
    state = state.copyWith(
      chatHistory: session.messages,
      activeSessionId: sessionId,
    );
  }

  Future<void> deleteSession(String sessionId) async {
    final sessions = state.sessions.where((s) => s.id != sessionId).toList();
    state = state.copyWith(sessions: sessions);

    if (state.activeSessionId == sessionId) {
      if (sessions.isNotEmpty) {
        switchSession(sessions.first.id);
      } else {
        state = state.copyWith(clearActiveSession: true, chatHistory: []);
      }
    }

    await _deleteSessionFromFirestore(sessionId);
  }

  void _autoSaveCurrentSession() {
    if (state.activeSessionId == null) return;

    final existingIndex = state.sessions.indexWhere((s) => s.id == state.activeSessionId);
    if (existingIndex == -1) return;

    final updated = state.sessions[existingIndex].copyWith(
      messages: state.chatHistory,
      title: state.chatHistory.isNotEmpty
          ? state.chatHistory.firstWhere((m) => m['role'] == 'user', orElse: () => state.chatHistory.first)['content'] ?? 'New Chat'
          : 'New Chat',
    );

    final newSessions = List<ChatSessionModel>.from(state.sessions);
    newSessions[existingIndex] = updated;
    state = state.copyWith(sessions: newSessions);

    _saveSession(updated);
  }

  Future<void> generateWorkoutPlan({
    required int age,
    required double weightKg,
    required double heightCm,
    required String gender,
    required String focus,
    required String experience,
    required List<String> supplements,
    required String recentWorkouts,
    required String nutritionSummary,
  }) async {
    debugPrint('[AiWorkoutController] generateWorkoutPlan called — isLoading=${state.isLoading}');
    state = state.copyWith(isLoading: true, clearError: true);

    try {
      final workoutJson = await _aiService.generateWorkoutPlan(
        age: age,
        weightKg: weightKg,
        heightCm: heightCm,
        gender: gender,
        focus: focus,
        experience: experience,
        supplements: supplements,
        recentWorkouts: recentWorkouts,
        nutritionSummary: nutritionSummary,
      );
      debugPrint('[AiWorkoutController] Workout plan received: ${workoutJson['workoutTitle']}');
      final workout = AiWorkoutModel.fromJson(workoutJson);
      state = state.copyWith(workout: workout, isLoading: false);
    } catch (e, st) {
      debugPrint('[AiWorkoutController] Error: $e');
      debugPrint('[AiWorkoutController] Stack: $st');
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
    }
  }

  Future<String> generateChatResponse({
    required String userMessage,
    required int age,
    required double weightKg,
    required double heightCm,
    required String gender,
    required String focus,
    required String experience,
    required List<String> supplements,
    required String recentWorkouts,
    required String nutritionSummary,
  }) async {
    debugPrint('[AiWorkoutController] generateChatResponse called — "$userMessage"');
    state = state.copyWith(isLoading: true, clearError: true);

    final updatedHistory = [
      ...state.chatHistory,
      {'role': 'user', 'content': userMessage},
    ];

    try {
      final response = await _aiService.generateChatResponse(
        userMessage: userMessage,
        chatHistory: state.chatHistory,
        age: age,
        weightKg: weightKg,
        heightCm: heightCm,
        gender: gender,
        focus: focus,
        experience: experience,
        supplements: supplements,
        recentWorkouts: recentWorkouts,
        nutritionSummary: nutritionSummary,
      );
      debugPrint('[AiWorkoutController] Chat response received (${response.length} chars)');

      final newHistory = [
        ...updatedHistory,
        {'role': 'model', 'content': response},
      ];

      state = state.copyWith(
        isLoading: false,
        chatHistory: newHistory,
      );

      _autoSaveCurrentSession();

      return response;
    } catch (e, st) {
      debugPrint('[AiWorkoutController] Chat error: $e');
      debugPrint('[AiWorkoutController] Stack: $st');
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
      rethrow;
    }
  }

  void clearWorkout() {
    state = AiWorkoutState.empty();
  }

  void updateChatHistory(List<Map<String, String>> history) {
    state = state.copyWith(chatHistory: history);
    _autoSaveCurrentSession();
  }

  void clearChatHistory() {
    state = state.copyWith(chatHistory: []);
    _autoSaveCurrentSession();
  }

  void clearError() {
    state = state.copyWith(clearError: true);
  }
}

final aiWorkoutControllerProvider =
    StateNotifierProvider<AiWorkoutController, AiWorkoutState>((ref) {
  final aiService = ref.read(aiServiceProvider);
  return AiWorkoutController(aiService, ref);
});
