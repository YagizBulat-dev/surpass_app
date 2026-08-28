import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers.dart';
import '../../../features/auth/controllers/auth_controller.dart';
import '../../../features/daily_stats/controllers/daily_stats_notifier.dart';

class WaterLogEntry {
  final String id;
  final double amountMl;
  final DateTime timestamp;

  const WaterLogEntry({
    required this.id,
    required this.amountMl,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'amountMl': amountMl,
        'timestamp': timestamp.toIso8601String(),
      };

  factory WaterLogEntry.fromMap(Map<dynamic, dynamic> map) => WaterLogEntry(
        id: map['id'] as String? ?? '',
        amountMl: (map['amountMl'] as num?)?.toDouble() ?? 0,
        timestamp: DateTime.tryParse(map['timestamp'] as String? ?? '') ??
            DateTime.now(),
      );
}

class HydrationState {
  final double intakeLiters;
  final double goalLiters;
  final List<WaterLogEntry> logs;
  final DateTime selectedDate;

  const HydrationState({
    required this.intakeLiters,
    required this.goalLiters,
    required this.logs,
    required this.selectedDate,
  });

  double get progress =>
      goalLiters > 0 ? (intakeLiters / goalLiters).clamp(0.0, 1.0) : 0.0;

  bool get isComplete => intakeLiters >= goalLiters;

  double get remainingLiters => (goalLiters - intakeLiters).clamp(0.0, goalLiters);

  factory HydrationState.zero() => HydrationState(
        intakeLiters: 0,
        goalLiters: 3.0,
        logs: const [],
        selectedDate: DateTime.now(),
      );

  HydrationState copyWith({
    double? intakeLiters,
    double? goalLiters,
    List<WaterLogEntry>? logs,
    DateTime? selectedDate,
  }) {
    return HydrationState(
      intakeLiters: intakeLiters ?? this.intakeLiters,
      goalLiters: goalLiters ?? this.goalLiters,
      logs: logs ?? this.logs,
      selectedDate: selectedDate ?? this.selectedDate,
    );
  }

  Map<String, dynamic> toJson() => {
        'intakeLiters': intakeLiters,
        'goalLiters': goalLiters,
        'logs': logs.map((l) => l.toMap()).toList(),
      };

  factory HydrationState.fromJson(Map<String, dynamic> json) =>
      HydrationState(
        intakeLiters: (json['intakeLiters'] as num?)?.toDouble() ?? 0,
        goalLiters: (json['goalLiters'] as num?)?.toDouble() ?? 3.0,
        logs: (json['logs'] as List<dynamic>?)
                ?.map((l) => WaterLogEntry.fromMap(l as Map))
                .toList() ??
            [],
        selectedDate: DateTime.now(),
      );
}

class HydrationController extends StateNotifier<HydrationState> {
  final Ref _ref;

  HydrationController(this._ref) : super(HydrationState.zero()) {
    _loadHydration();
  }

  static String _dateKey(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

  String _hiveKey(String userId, DateTime date) =>
      '${userId}_hydration_${_dateKey(date)}';

  Future<void> _loadHydration() async {
    final userId = _ref.read(currentUserIdProvider);
    if (userId == null) {
      state = HydrationState.zero();
      return;
    }

    final hive = _ref.read(hiveServiceProvider);
    final selectedDate = state.selectedDate;

    final cached = hive.hydration.get(_hiveKey(userId, selectedDate));
    if (cached != null) {
      final loaded = HydrationState.fromJson(cached as Map<String, dynamic>)
          .copyWith(selectedDate: selectedDate);
      state = loaded;
    }

    // Sync goal from DailyStats
    final dailyStats = _ref.read(dailyStatsNotifierProvider).entry;
    if (state.goalLiters != dailyStats.waterGoalLiters) {
      state = state.copyWith(goalLiters: dailyStats.waterGoalLiters);
    }
  }

  Future<void> _saveHydration() async {
    final userId = _ref.read(currentUserIdProvider);
    if (userId == null) return;

    final hive = _ref.read(hiveServiceProvider);
    final firestore = _ref.read(firestoreServiceProvider);

    final data = state.toJson();
    final userIdVal = userId;

    await hive.hydration.put(_hiveKey(userIdVal, state.selectedDate), data);

    final dateKey = _dateKey(state.selectedDate);
    firestore.writeDoc(
      firestore.hydrationDoc(userIdVal, dateKey),
      data,
    );
  }

  void addWater(double liters) {
    final entry = WaterLogEntry(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      amountMl: liters * 1000,
      timestamp: DateTime.now(),
    );

    state = state.copyWith(
      intakeLiters: state.intakeLiters + liters,
      logs: [...state.logs, entry],
    );

    _saveHydration();
    _ref
        .read(dailyStatsNotifierProvider.notifier)
        .onHydrationChanged(state.intakeLiters);
  }

  void removeWater(String logId) {
    final entry = state.logs.firstWhere((l) => l.id == logId);
    final newIntake = (state.intakeLiters - entry.amountMl / 1000).clamp(0.0, 999.0);

    state = state.copyWith(
      intakeLiters: newIntake,
      logs: state.logs.where((l) => l.id != logId).toList(),
    );

    _saveHydration();
    _ref
        .read(dailyStatsNotifierProvider.notifier)
        .onHydrationChanged(state.intakeLiters);
  }

  void recalculateGoal({required double weightKg, required int activeMinutesToday}) {
    double base = weightKg * 0.035;
    if (activeMinutesToday > 45) {
      base += 0.5;
    } else if (activeMinutesToday > 20) {
      base += 0.25;
    }

    state = state.copyWith(goalLiters: base);
    _saveHydration();
    _ref
        .read(dailyStatsNotifierProvider.notifier)
        .onHydrationGoalChanged(base);
  }

  void selectDate(DateTime date) {
    state = state.copyWith(selectedDate: date);
    _loadHydration();
  }
}

final hydrationControllerProvider =
    StateNotifierProvider<HydrationController, HydrationState>((ref) {
  return HydrationController(ref);
});
