import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:gpt_markdown/gpt_markdown.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/typography.dart';
import '../../../core/constants/spacing.dart';
import '../../../features/auth/controllers/auth_controller.dart';
import '../../../features/workout/controllers/workout_controller.dart';
import '../../../features/nutrition/controllers/nutrition_controller.dart';
import '../../../shared/models/ai_workout_model.dart';
import '../../../shared/models/chat_session_model.dart';
import '../../../shared/models/user_model.dart';
import '../controllers/ai_workout_controller.dart';
import '../data/ai_service.dart';
import '../../../l10n/app_localizations.dart';

class AICoachChatScreen extends ConsumerStatefulWidget {
  const AICoachChatScreen({super.key});

  @override
  ConsumerState<AICoachChatScreen> createState() => _AICoachChatScreenState();
}

class _AICoachChatScreenState extends ConsumerState<AICoachChatScreen> {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();
  final _imagePicker = ImagePicker();
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  StreamSubscription<String>? _streamSubscription;
  String _streamingContent = '';
  File? _selectedImage;

  bool get _isProcessing => ref.read(aiWorkoutControllerProvider).isLoading;

  final List<_ChatMessage> _messages = [
    _ChatMessage(
      isUser: false,
      content: 'Hey! I\'m your AI Fitness Coach. Ask me anything about workouts, nutrition, or form.',
      timestamp: 'Now',
    ),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final state = ref.read(aiWorkoutControllerProvider);
      if (state.activeSessionId == null) {
        ref.read(aiWorkoutControllerProvider.notifier).startNewSession();
      }
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    _streamSubscription?.cancel();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  UserModel? get _user => ref.read(authControllerProvider).valueOrNull;

  void _syncMessagesFromHistory() {
    final chatHistory = ref.read(aiWorkoutControllerProvider).chatHistory;
    final newMessages = <_ChatMessage>[
      _ChatMessage(
        isUser: false,
        content: 'Hey! I\'m your AI Fitness Coach. Ask me anything about workouts, nutrition, or form.',
        timestamp: 'Now',
      ),
    ];
    for (final entry in chatHistory) {
      final role = entry['role'] ?? 'user';
      final content = entry['content'] ?? '';
      newMessages.add(_ChatMessage(
        isUser: role == 'user',
        content: content,
        timestamp: 'Now',
      ));
    }
    setState(() {
      _messages.clear();
      _messages.addAll(newMessages);
    });
    _scrollToBottom();
  }

  String _buildRecentWorkoutsSummary() {
    final workoutState = ref.read(workoutControllerProvider);
    final recent = workoutState.weeklyWorkouts.take(7).toList();
    if (recent.isEmpty) return AppLocalizations.of(context)!.noRecentWorkouts;

    final buffer = StringBuffer();
    for (final w in recent) {
      final date = w.scheduledDate != null
          ? '${w.scheduledDate!.day}/${w.scheduledDate!.month}/${w.scheduledDate!.year}'
          : 'Unknown date';
      final exercises = w.exercises.map((e) => e.name).join(', ');
      buffer.writeln('- $date: ${w.name} | Exercises: $exercises | Completed: ${w.isCompleted}');
    }
    return buffer.toString();
  }

  String _buildNutritionSummary() {
    final nutritionState = ref.read(nutritionControllerProvider);
    if (nutritionState.meals.isEmpty) return AppLocalizations.of(context)!.noMealsToday;

    final meals = nutritionState.meals.map((m) => '${m.name} (${m.calories}cal)').join(', ');
    return 'Today: ${nutritionState.caloriesConsumed}/${nutritionState.calorieGoal}cal | '
        'P: ${nutritionState.proteinConsumed.toStringAsFixed(0)}g | '
        'C: ${nutritionState.carbsConsumed.toStringAsFixed(0)}g | '
        'F: ${nutritionState.fatConsumed.toStringAsFixed(0)}g | '
        'Meals: $meals';
  }

  Future<void> _pickImage() async {
    final picked = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1024,
      maxHeight: 1024,
      imageQuality: 85,
    );

    if (picked != null) {
      setState(() {
        _selectedImage = File(picked.path);
      });
    }
  }

  void _removeSelectedImage() {
    setState(() {
      _selectedImage = null;
    });
  }

  void _showErrorSnackBar(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: AppColors.onError)),
        backgroundColor: AppColors.errorContainer,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 4),
      ),
    );
  }

  void _openDrawer() {
    _scaffoldKey.currentState?.openDrawer();
  }

  Future<void> _sendChatMessage(String text) async {
    if ((text.isEmpty && _selectedImage == null) || _isProcessing) return;

    final user = _user;
    if (user == null) {
      _showErrorSnackBar(AppLocalizations.of(context)!.errorSignIn);
      return;
    }

    final imageFile = _selectedImage;
    final messageText = text.isNotEmpty ? text : AppLocalizations.of(context)!.whatsInPhoto;

    setState(() {
      _messages.add(_ChatMessage(
        isUser: true,
        content: messageText,
        timestamp: 'Now',
        imageFile: imageFile,
      ));
      _selectedImage = null;
    });
    _messageController.clear();
    _scrollToBottom();

    debugPrint('[ChatScreen] Sending chat message: "$text"');

    try {
      final aiService = ref.read(aiServiceProvider);
      final controller = ref.read(aiWorkoutControllerProvider.notifier);

      final chatHistory = ref.read(aiWorkoutControllerProvider).chatHistory;

      setState(() {
        _messages.add(_ChatMessage(
          isUser: false,
          content: '',
          timestamp: 'Now',
          isStreaming: true,
        ));
        _streamingContent = '';
      });
      _scrollToBottom();

      final recentWorkouts = _buildRecentWorkoutsSummary();
      final nutritionSummary = _buildNutritionSummary();

      final stream = aiService.generateChatResponseStream(
        userMessage: text,
        chatHistory: chatHistory,
        age: user.biometrics.age,
        weightKg: user.biometrics.weightKg,
        heightCm: user.biometrics.heightCm,
        gender: user.biometrics.gender.name,
        focus: user.trainingProfile.focus.name,
        experience: _experienceLabel(user.trainingProfile.experienceYears),
        supplements: user.supplements,
        recentWorkouts: recentWorkouts,
        nutritionSummary: nutritionSummary,
      );

      _streamSubscription = stream.listen(
        (chunk) {
          if (mounted) {
            setState(() {
              _streamingContent += chunk;
              final idx = _messages.indexWhere((m) => m.isStreaming);
              if (idx != -1) {
                _messages[idx] = _ChatMessage(
                  isUser: false,
                  content: _streamingContent,
                  timestamp: 'Now',
                  isStreaming: true,
                );
              }
            });
            _scrollToBottom();
          }
        },
        onDone: () {
          if (mounted) {
            setState(() {
              final idx = _messages.indexWhere((m) => m.isStreaming);
              if (idx != -1) {
                _messages[idx] = _ChatMessage(
                  isUser: false,
                  content: _streamingContent,
                  timestamp: 'Now',
                );
              }
            });

            final updatedHistory = [
              ...chatHistory,
              {'role': 'user', 'content': text},
              {'role': 'assistant', 'content': _streamingContent},
            ];
            controller.updateChatHistory(updatedHistory);

            _scrollToBottom();
          }
        },
        onError: (e) {
          debugPrint('[ChatScreen] Stream error: $e');
          final isRateLimit = e.toString().contains('429') || e.toString().contains('Rate limit');
          if (mounted) {
            setState(() {
              _messages.removeWhere((m) => m.isStreaming);
              _messages.add(_ChatMessage(
                isUser: false,
                content: isRateLimit
                    ? AppLocalizations.of(context)!.errorRateLimit
                    : AppLocalizations.of(context)!.errorProcessing,
                timestamp: 'Now',
                isError: true,
              ));
            });
            _scrollToBottom();
          }
        },
      );
    } catch (e) {
      debugPrint('[ChatScreen] Chat error: $e');
      final isRateLimit = e.toString().contains('429') || e.toString().contains('Rate limit');
      if (mounted) {
        _showErrorSnackBar(isRateLimit
            ? AppLocalizations.of(context)!.errorRateLimit
            : AppLocalizations.of(context)!.errorAiCoach);
        setState(() {
          _messages.removeWhere((m) => m.isLoading || m.isStreaming);
          _messages.add(_ChatMessage(
            isUser: false,
            content: isRateLimit
                ? AppLocalizations.of(context)!.errorRateLimit
                : AppLocalizations.of(context)!.errorProcessing,
            timestamp: 'Now',
            isError: true,
          ));
        });
        _scrollToBottom();
      }
    }
  }

  String _experienceLabel(int years) {
    if (years <= 1) return 'beginner';
    if (years <= 3) return 'intermediate';
    return 'advanced';
  }

  void _onAiWorkoutStateChange(AiWorkoutState? prev, AiWorkoutState next) {
    if (!mounted) return;

    final previous = prev ?? AiWorkoutState.empty();

    if (!previous.isLoading && next.isLoading && next != previous) {
      setState(() {
        _messages.add(_ChatMessage(
          isUser: false,
          content: '',
          timestamp: 'Now',
          isLoading: true,
        ));
      });
      _scrollToBottom();
    }

    if (previous.isLoading && !next.isLoading && next.hasWorkout) {
      setState(() {
        _messages.removeWhere((m) => m.isLoading);
        _messages.add(_ChatMessage(
          isUser: false,
          content: '',
          timestamp: 'Now',
          workout: next.workout,
          isWorkout: true,
        ));
      });
      _scrollToBottom();
      debugPrint('[ChatScreen] Workout plan received: ${next.workout!.workoutTitle}');
    }

    if (previous.isLoading && !next.isLoading && next.errorMessage != null) {
      setState(() {
        _messages.removeWhere((m) => m.isLoading);
        _messages.add(_ChatMessage(
          isUser: false,
          content: AppLocalizations.of(context)!.errorWorkoutGen,
          timestamp: 'Now',
          isError: true,
        ));
      });
      _scrollToBottom();
      _showErrorSnackBar('Workout generation failed: ${next.errorMessage}');
    }

    if (previous.activeSessionId != next.activeSessionId && next.activeSessionId != null) {
      _syncMessagesFromHistory();
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AiWorkoutState>(aiWorkoutControllerProvider, _onAiWorkoutStateChange);

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors.background,
      drawer: _buildHistoryDrawer(),
      body: Column(
        children: [
          _buildTopBar(context),
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.marginMobile),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                return _buildMessageBubble(_messages[index]);
              },
            ),
          ),
          _buildInputArea(),
        ],
      ),
    );
  }

  Widget _buildHistoryDrawer() {
    final aiState = ref.watch(aiWorkoutControllerProvider);
    final sessions = aiState.sessions;
    final activeId = aiState.activeSessionId;

    return Drawer(
      backgroundColor: AppColors.surface,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Row(
                children: [
                  Icon(Icons.history, color: AppColors.cyanAccent, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    AppLocalizations.of(context)!.chatHistory,
                    style: AppTypography.labelBold.copyWith(
                      color: AppColors.primaryFixed,
                      letterSpacing: 1,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
            const Divider(color: AppColors.outlineVariant, height: 1),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    ref.read(aiWorkoutControllerProvider.notifier).startNewSession();
                    _syncMessagesFromHistory();
                    Navigator.of(context).pop();
                  },
                  icon: const Icon(Icons.add_comment_outlined, size: 18),
                  label: Text(AppLocalizations.of(context)!.newChat),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.cyanAccent,
                    foregroundColor: AppColors.background,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 4),
            Expanded(
              child: sessions.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.chat_bubble_outline,
                                color: AppColors.onSurfaceVariant.withOpacity(0.4), size: 40),
                            const SizedBox(height: 12),
                            Text(
                              AppLocalizations.of(context)!.noConversations,
                              style: AppTypography.bodyMedium.copyWith(
                                color: AppColors.onSurfaceVariant,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      itemCount: sessions.length,
                      itemBuilder: (context, index) {
                        final session = sessions[index];
                        final isActive = session.id == activeId;
                        final msgCount = session.messages.length;
                        final date = session.createdAt;
                        final dateStr = '${date.day}/${date.month}/${date.year}';

                        return Dismissible(
                          key: Key(session.id),
                          direction: DismissDirection.endToStart,
                          background: Container(
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.only(right: 16),
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.error.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(Icons.delete_outline,
                                color: AppColors.error, size: 20),
                          ),
                          confirmDismiss: (_) async {
                            return await showDialog<bool>(
                              context: context,
                              builder: (ctx) => AlertDialog(
                                backgroundColor: AppColors.surfaceContainerLow,
                                title: Text(AppLocalizations.of(context)!.deleteConversation),
                                content: Text(
                                  '"${session.title}" will be permanently deleted.',
                                  style: AppTypography.bodyMedium.copyWith(
                                    color: AppColors.onSurfaceVariant,
                                    fontSize: 13,
                                  ),
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.of(ctx).pop(false),
                                    child: Text(AppLocalizations.of(context)!.cancel),
                                  ),
                                  TextButton(
                                    onPressed: () => Navigator.of(ctx).pop(true),
                                    child: Text(AppLocalizations.of(context)!.delete,
                                        style: const TextStyle(color: AppColors.error)),
                                  ),
                                ],
                              ),
                            );
                          },
                          onDismissed: (_) {
                            ref.read(aiWorkoutControllerProvider.notifier).deleteSession(session.id);
                          },
                          child: ListTile(
                            dense: true,
                            selected: isActive,
                            selectedTileColor: AppColors.cyanAccent.withOpacity(0.1),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                            leading: Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: isActive
                                    ? AppColors.cyanAccent.withOpacity(0.2)
                                    : AppColors.surfaceContainerLow,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                isActive ? Icons.chat : Icons.chat_bubble_outline,
                                color: isActive ? AppColors.cyanAccent : AppColors.onSurfaceVariant,
                                size: 18,
                              ),
                            ),
                            title: Text(
                              session.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.bodyMedium.copyWith(
                                color: isActive ? AppColors.cyanAccent : AppColors.onSurface,
                                fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                                fontSize: 13,
                              ),
                            ),
                            subtitle: Text(
                              '$msgCount messages • $dateStr',
                              style: AppTypography.labelSmall.copyWith(
                                color: AppColors.onSurfaceVariant,
                                fontSize: 10,
                              ),
                            ),
                            onTap: () {
                              ref.read(aiWorkoutControllerProvider.notifier).switchSession(session.id);
                              _syncMessagesFromHistory();
                              Navigator.of(context).pop();
                            },
                          ),
                        );
                      },
                    ),
            ),
            const Divider(color: AppColors.outlineVariant, height: 1),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
              child: SizedBox(
                width: double.infinity,
                child: TextButton.icon(
                  onPressed: () async {
                    final activeSession = aiState.activeSession;
                    if (activeSession == null) return;
                    final confirmed = await showDialog<bool>(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        backgroundColor: AppColors.surfaceContainerLow,
                        title: Text(AppLocalizations.of(context)!.clearChatConfirm),
                        content: Text(
                          AppLocalizations.of(context)!.clearChatDesc,
                          style: const TextStyle(fontSize: 13),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(ctx).pop(false),
                            child: Text(AppLocalizations.of(context)!.cancel),
                          ),
                          TextButton(
                            onPressed: () => Navigator.of(ctx).pop(true),
                            child: Text(AppLocalizations.of(context)!.clear,
                                style: const TextStyle(color: AppColors.error)),
                          ),
                        ],
                      ),
                    );
                    if (confirmed == true && mounted) {
                      ref.read(aiWorkoutControllerProvider.notifier).clearChatHistory();
                      _syncMessagesFromHistory();
                      if (context.mounted) Navigator.of(context).pop();
                    }
                  },
                  label: Text(AppLocalizations.of(context)!.clearCurrentChat),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.onSurfaceVariant,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top,
        left: AppSpacing.marginMobile,
        right: AppSpacing.marginMobile,
        bottom: 12,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(bottom: BorderSide(color: AppColors.outlineVariant)),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => context.pop(),
            icon: const Icon(Icons.arrow_back_ios, color: AppColors.onSurface),
            padding: EdgeInsets.zero,
          ),
          const SizedBox(width: 8),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.cyanAccent, width: 2),
              boxShadow: [
                BoxShadow(
                  color: AppColors.cyanAccent.withOpacity(0.3),
                  blurRadius: 8,
                ),
              ],
            ),
            child: ClipOval(
              child: Container(
                color: AppColors.surfaceContainerHigh,
                child: const Icon(Icons.smart_toy,
                    color: AppColors.cyanAccent, size: 24),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppLocalizations.of(context)!.aiCoach,
                  style: AppTypography.labelBold.copyWith(
                    color: AppColors.primaryFixed,
                    letterSpacing: 1,
                  ),
                ),
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: _isProcessing
                            ? AppColors.coralAccent
                            : AppColors.primaryFixed,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      _isProcessing ? AppLocalizations.of(context)!.processing : AppLocalizations.of(context)!.activeAnalysis,
                      style: AppTypography.labelSmall.copyWith(
                        color: AppColors.onSurfaceVariant,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: _openDrawer,
            icon: const Icon(Icons.history,
                color: AppColors.onSurfaceVariant, size: 20),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(_ChatMessage message) {
    if (message.isLoading) {
      return Align(
        alignment: Alignment.centerLeft,
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
              bottomLeft: Radius.circular(4),
              bottomRight: Radius.circular(16),
            ),
            border: Border.all(
              color: AppColors.primaryFixed.withOpacity(0.3),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.cyanAccent,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                AppLocalizations.of(context)!.thinking,
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.onSurfaceVariant,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (message.isWorkout) {
      return _buildWorkoutBubble(message.workout!);
    }

    if (message.isUser) {
      return Align(
        alignment: Alignment.centerRight,
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.primaryFixed,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
              bottomLeft: Radius.circular(16),
              bottomRight: Radius.circular(4),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (message.imageFile != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.file(
                    message.imageFile!,
                    width: 200,
                    height: 150,
                    fit: BoxFit.cover,
                  ),
                ),
              if (message.imageFile != null && message.content.isNotEmpty)
                const SizedBox(height: 8),
              if (message.content.isNotEmpty)
                Text(
                  message.content,
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.onPrimaryFixed,
                  ),
                ),
            ],
          ),
        ),
      );
    }

    final isError = message.isError;
    final isStreaming = message.isStreaming;

    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isError
              ? AppColors.errorContainer.withOpacity(0.3)
              : AppColors.surfaceContainerLow,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
            bottomLeft: Radius.circular(4),
            bottomRight: Radius.circular(16),
          ),
          border: Border.all(
            color: isError
                ? AppColors.error.withOpacity(0.5)
                : AppColors.primaryFixed.withOpacity(0.3),
          ),
          boxShadow: [
            BoxShadow(
              color: (isError ? AppColors.error : AppColors.primaryFixed)
                  .withOpacity(0.05),
              blurRadius: 10,
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isError)
              Padding(
                padding: const EdgeInsets.only(right: 8, top: 2),
                child: Icon(Icons.error_outline, size: 16, color: AppColors.error),
              ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GptMarkdown(
                    message.content,
                    style: AppTypography.bodyMedium.copyWith(
                      color: isError ? AppColors.error : AppColors.onSurface,
                      fontSize: 13,
                    ),
                  ),
                  if (isStreaming)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: SizedBox(
                        width: 12,
                        height: 12,
                        child: CircularProgressIndicator(
                          strokeWidth: 1.5,
                          color: AppColors.cyanAccent,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWorkoutBubble(AiWorkoutModel workout) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.cyanAccent.withOpacity(0.4),
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.cyanAccent.withOpacity(0.05),
              blurRadius: 10,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppColors.cyanAccent,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    workout.workoutTitle.toUpperCase(),
                    style: AppTypography.labelBold.copyWith(
                      color: AppColors.cyanAccent,
                      letterSpacing: 1,
                      fontSize: 10,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _buildWorkoutStat(AppLocalizations.of(context)!.duration, '${workout.estimatedDurationMin} min', AppColors.coralAccent),
                const SizedBox(width: 16),
                _buildWorkoutStat(AppLocalizations.of(context)!.exercisesCount, '${workout.exercises.length}', AppColors.primaryFixed),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 4,
              children: workout.targetMuscles.map((muscle) {
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppColors.primaryFixed.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    muscle,
                    style: AppTypography.labelSmall.copyWith(
                      color: AppColors.primaryFixed,
                      fontSize: 10,
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
            const Divider(color: AppColors.outlineVariant, height: 1),
            const SizedBox(height: 12),
            ...workout.exercises.map((exercise) => _buildExerciseItem(exercise)),
          ],
        ),
      ),
    );
  }

  Widget _buildExerciseItem(AiExerciseModel exercise) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            exercise.name,
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${exercise.sets} sets x ${exercise.reps} reps  •  ${exercise.restSeconds}s rest',
            style: AppTypography.labelSmall.copyWith(
              color: AppColors.onSurfaceVariant,
              fontSize: 11,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.cyanAccent.withOpacity(0.08),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.lightbulb_outline, size: 14, color: AppColors.cyanAccent),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    exercise.coachingTip,
                    style: AppTypography.bodyMedium.copyWith(
                      color: AppColors.onSurface,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkoutStat(String label, String value, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: AppTypography.headlineSmall.copyWith(
            color: color,
            fontSize: 18,
          ),
        ),
        Text(
          label,
          style: AppTypography.labelSmall.copyWith(
            color: AppColors.onSurfaceVariant,
            fontSize: 10,
          ),
        ),
      ],
    );
  }

  Widget _buildInputArea() {
    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).padding.bottom + 12,
        left: AppSpacing.marginMobile,
        right: AppSpacing.marginMobile,
        top: 12,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.outlineVariant)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_selectedImage != null)
            Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.outlineVariant),
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.file(
                      _selectedImage!,
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppLocalizations.of(context)!.photoAttached,
                          style: AppTypography.labelBold.copyWith(
                            color: AppColors.onSurface,
                            fontSize: 12,
                          ),
                        ),
                        Text(
                          AppLocalizations.of(context)!.aiAnalyzeImage,
                          style: AppTypography.labelSmall.copyWith(
                            color: AppColors.onSurfaceVariant,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: _removeSelectedImage,
                    icon: const Icon(Icons.close, size: 18),
                    color: AppColors.onSurfaceVariant,
                  ),
                ],
              ),
            ),
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLow,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.outlineVariant),
                ),
                child: IconButton(
                  onPressed: _isProcessing ? null : _pickImage,
                  icon: const Icon(Icons.photo_library_outlined,
                      color: AppColors.cyanAccent, size: 20),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: AppColors.outlineVariant),
                  ),
                  child: TextField(
                    controller: _messageController,
                    enabled: !_isProcessing,
                    style: AppTypography.bodyMedium.copyWith(
                      color: AppColors.onSurface,
                    ),
                    decoration: InputDecoration(
                      hintText: AppLocalizations.of(context)!.askCoach,
                      hintStyle: AppTypography.bodyMedium.copyWith(
                        color: AppColors.onSurfaceVariant.withOpacity(0.5),
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                    ),
                    onSubmitted: (text) => _sendChatMessage(text),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: _isProcessing
                    ? null
                    : () => _sendChatMessage(_messageController.text.trim()),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: _isProcessing
                        ? AppColors.surfaceContainerHighest
                        : AppColors.primaryFixed,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.send,
                    color: _isProcessing
                        ? AppColors.onSurfaceVariant
                        : AppColors.onPrimaryFixed,
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ChatMessage {
  final bool isUser;
  final String content;
  final String timestamp;
  final bool isWorkout;
  final bool isLoading;
  final bool isStreaming;
  final bool isError;
  final AiWorkoutModel? workout;
  final File? imageFile;

  const _ChatMessage({
    required this.isUser,
    required this.content,
    required this.timestamp,
    this.isWorkout = false,
    this.isLoading = false,
    this.isStreaming = false,
    this.isError = false,
    this.workout,
    this.imageFile,
  });
}
