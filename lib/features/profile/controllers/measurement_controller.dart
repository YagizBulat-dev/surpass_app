import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../core/providers.dart';
import '../../../core/utils/body_composition_calculator.dart';
import '../../../features/auth/controllers/auth_controller.dart';
import '../../../shared/models/measurement_entry.dart';
import '../../../shared/models/user_model.dart';

// ── State ────────────────────────────────────────────────────────────────────

class MeasurementState {
  final List<MeasurementEntry> history;
  final MeasurementEntry? latest;
  final bool isLoading;

  const MeasurementState({
    this.history = const [],
    this.latest,
    this.isLoading = true,
  });

  MeasurementState copyWith({
    List<MeasurementEntry>? history,
    MeasurementEntry? latest,
    bool? isLoading,
  }) {
    return MeasurementState(
      history: history ?? this.history,
      latest: latest ?? this.latest,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

// ── Notifier ─────────────────────────────────────────────────────────────────

/// Manages body measurement history (US Navy method).
///
/// Persistence strategy mirrors [DailyStatsNotifier]:
///   1. Hive → immediate write (offline-first)
///   2. Firestore → background sync
///
/// Hive keys are namespaced as `{userId}_{entryId}` to ensure
/// multi-user data isolation.
class MeasurementController extends StateNotifier<MeasurementState> {
  final Ref _ref;

  MeasurementController(this._ref) : super(const MeasurementState()) {
    _loadHistory();
  }

  // ── Load ──────────────────────────────────────────────────────────────────

  Future<void> _loadHistory() async {
    final userId = _ref.read(currentUserIdProvider);
    if (userId == null) {
      state = state.copyWith(isLoading: false);
      return;
    }

    final hive = _ref.read(hiveServiceProvider);

    // 1. Try Hive first (instant) — read only keys prefixed with this user
    final prefix = '${userId}_';
    final entries = <MeasurementEntry>[];
    for (final key in hive.measurements.keys) {
      if (key is String && key.startsWith(prefix)) {
        final raw = hive.measurements.get(key);
        if (raw != null) {
          entries.add(MeasurementEntry.fromMap(Map<String, dynamic>.from(raw)));
        }
      }
    }
    entries.sort((a, b) => b.recordedAt.compareTo(a.recordedAt));

    // Migrate any legacy keys (UUID-only, no userId prefix)
    await _migrateLegacyKeys(hive, userId);

    if (entries.isNotEmpty) {
      state = state.copyWith(history: entries, latest: entries.first, isLoading: false);
      return;
    }

    // 2. Fallback: Firestore
    try {
    final firestore = _ref.read(firestoreServiceProvider);
    final snapshot = await firestore.measurementsCol(userId).orderBy('recordedAt', descending: true).get();
    final firestoreEntries = snapshot.docs
        .map((doc) => MeasurementEntry.fromMap(doc.data() as Map<String, dynamic>))
        .toList();

    // Warm Hive cache with namespaced keys
    for (final entry in firestoreEntries) {
      await hive.measurements.put('${userId}_${entry.id}', entry.toMap());
    }

    state = state.copyWith(
      history: firestoreEntries,
      latest: firestoreEntries.isNotEmpty ? firestoreEntries.first : null,
      isLoading: false,
    );
    } catch (_) {
      state = state.copyWith(isLoading: false);
    }
  }

  /// One-time migration: re-key legacy UUID-only entries with userId prefix.
  Future<void> _migrateLegacyKeys(dynamic hive, String userId) async {
    final prefix = '${userId}_';
    final toDelete = <dynamic>[];
    for (final key in hive.measurements.keys.toList()) {
      if (key is String && !key.startsWith(prefix)) {
        final raw = hive.measurements.get(key);
        if (raw != null) {
          final map = Map<String, dynamic>.from(raw);
          if (map['userId'] == userId) {
            // Migrate: re-key with userId prefix
            await hive.measurements.put('$prefix$key', map);
          }
        }
        toDelete.add(key);
      }
    }
    if (toDelete.isNotEmpty) {
      await hive.measurements.deleteAll(toDelete);
    }
  }

  // ── Save ──────────────────────────────────────────────────────────────────

  Future<void> saveMeasurement({
    required double neckCm,
    required double waistCm,
    double? hipCm,
  }) async {
    final userId = _ref.read(currentUserIdProvider);
    if (userId == null) return;

    // Get user biometrics for height/weight/gender
    final user = _ref.read(authControllerProvider).valueOrNull;
    if (user == null) return;

    final biometrics = user.biometrics;
    final gender = biometrics.gender;

    // Calculate body fat percentage
    final bfPct = BodyCompositionCalculator.calculateBodyFatPercent(
      gender: gender,
      heightCm: biometrics.heightCm,
      neckCm: neckCm,
      waistCm: waistCm,
      hipCm: hipCm,
    );

    if (bfPct == null) return;

    final weightKg = biometrics.weightKg;
    final leanMass = BodyCompositionCalculator.calculateLeanMassKg(weightKg, bfPct);
    final fatMass = BodyCompositionCalculator.calculateFatMassKg(weightKg, bfPct);

    final entry = MeasurementEntry(
      id: const Uuid().v4(),
      userId: userId,
      neckCm: neckCm,
      waistCm: waistCm,
      hipCm: hipCm,
      bodyFatPct: bfPct,
      leanMassKg: leanMass,
      fatMassKg: fatMass,
      weightKgSnapshot: weightKg,
      recordedAt: DateTime.now(),
    );

    // 1. Hive — immediate (namespaced key)
    final hive = _ref.read(hiveServiceProvider);
    await hive.measurements.put('${userId}_${entry.id}', entry.toMap());

    // 2. Firestore — background
    _syncToFirestore(userId, entry);

    // Update state
    final updatedHistory = [entry, ...state.history];
    state = state.copyWith(history: updatedHistory, latest: entry);
  }

  // ── Delete ────────────────────────────────────────────────────────────────

  Future<void> deleteMeasurement(String id) async {
    final userId = _ref.read(currentUserIdProvider);
    if (userId == null) return;

    // 1. Hive (namespaced key)
    final hive = _ref.read(hiveServiceProvider);
    await hive.measurements.delete('${userId}_$id');

    // 2. Firestore
    final firestore = _ref.read(firestoreServiceProvider);
    await firestore.measurementsCol(userId).doc(id).delete();

    // Update state
    final updatedHistory = state.history.where((e) => e.id != id).toList();
    state = state.copyWith(
      history: updatedHistory,
      latest: updatedHistory.isNotEmpty ? updatedHistory.first : null,
    );
  }

  // ── Persistence ───────────────────────────────────────────────────────────

  void _syncToFirestore(String userId, MeasurementEntry entry) {
    final firestore = _ref.read(firestoreServiceProvider);
    firestore
        .measurementsCol(userId)
        .doc(entry.id)
        .set(entry.toMap())
        .catchError((e) => print('[MeasurementController] Firestore sync error: $e'));
  }

  // ── Helpers ───────────────────────────────────────────────────────────────

  /// Preview body fat calculation without saving (for real-time UI).
  static double? previewBodyFat({
    required Gender gender,
    required double heightCm,
    required double neckCm,
    required double waistCm,
    double? hipCm,
  }) {
    return BodyCompositionCalculator.calculateBodyFatPercent(
      gender: gender,
      heightCm: heightCm,
      neckCm: neckCm,
      waistCm: waistCm,
      hipCm: hipCm,
    );
  }
}

// ── Provider ──────────────────────────────────────────────────────────────────

final measurementControllerProvider =
    StateNotifierProvider<MeasurementController, MeasurementState>((ref) {
  return MeasurementController(ref);
});
