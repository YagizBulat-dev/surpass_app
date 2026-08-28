/// US Navy body measurement record stored in Hive as a [Map].
/// No code generation needed — serialisation is manual via [toMap] / [fromMap].
class MeasurementEntry {
  final String id;            // UUID
  final String userId;

  // ── Raw inputs (US Navy formula) ──
  final double neckCm;
  final double waistCm;
  final double? hipCm;        // Required for female formula

  // ── Calculated results ──
  final double bodyFatPct;    // US Navy estimate
  final double leanMassKg;    // weight × (1 - BF%)
  final double fatMassKg;     // weight × BF%

  // ── Snapshot (for trend charts) ──
  final double weightKgSnapshot;
  final DateTime recordedAt;

  const MeasurementEntry({
    required this.id,
    required this.userId,
    required this.neckCm,
    required this.waistCm,
    this.hipCm,
    required this.bodyFatPct,
    required this.leanMassKg,
    required this.fatMassKg,
    required this.weightKgSnapshot,
    required this.recordedAt,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'userId': userId,
        'neckCm': neckCm,
        'waistCm': waistCm,
        'hipCm': hipCm,
        'bodyFatPct': bodyFatPct,
        'leanMassKg': leanMassKg,
        'fatMassKg': fatMassKg,
        'weightKgSnapshot': weightKgSnapshot,
        'recordedAt': recordedAt.toIso8601String(),
      };

  factory MeasurementEntry.fromMap(Map<dynamic, dynamic> map) {
    return MeasurementEntry(
      id: map['id'] as String? ?? '',
      userId: map['userId'] as String? ?? '',
      neckCm: (map['neckCm'] as num?)?.toDouble() ?? 0,
      waistCm: (map['waistCm'] as num?)?.toDouble() ?? 0,
      hipCm: (map['hipCm'] as num?)?.toDouble(),
      bodyFatPct: (map['bodyFatPct'] as num?)?.toDouble() ?? 0,
      leanMassKg: (map['leanMassKg'] as num?)?.toDouble() ?? 0,
      fatMassKg: (map['fatMassKg'] as num?)?.toDouble() ?? 0,
      weightKgSnapshot: (map['weightKgSnapshot'] as num?)?.toDouble() ?? 0,
      recordedAt: DateTime.tryParse(map['recordedAt'] as String? ?? '') ?? DateTime.now(),
    );
  }
}
