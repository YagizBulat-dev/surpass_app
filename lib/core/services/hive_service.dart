import 'package:hive_flutter/hive_flutter.dart';

/// Type IDs for all Hive adapters registered in this app.
/// Keep these constants centralised to avoid collisions.
class HiveTypeIds {
  static const int dailyStats = 10;
  static const int measurementEntry = 11;
  static const int workouts = 12;
  static const int nutrition = 13;
  static const int insights = 14;
  static const int hydration = 15;
}

/// Box name constants — prevent typos when opening boxes.
class HiveBoxNames {
  static const String dailyStats = 'daily_stats';
  static const String measurements = 'measurements';
  static const String workouts = 'workouts';
  static const String nutrition = 'nutrition';
  static const String insights = 'insights';
  static const String hydration = 'hydration';
}

/// Singleton service that owns Hive initialisation and provides
/// typed [Box] accessors to the rest of the app.
class HiveService {
  HiveService._();
  static final HiveService instance = HiveService._();

  Box<Map>? _dailyStatsBox;
  Box<Map>? _measurementsBox;
  Box<Map>? _workoutsBox;
  Box<Map>? _nutritionBox;
  Box<Map>? _insightsBox;
  Box<Map>? _hydrationBox;

  /// Must be called once in [main] before [runApp].
  Future<void> init() async {
    await Hive.initFlutter();
    _dailyStatsBox = await Hive.openBox<Map>(HiveBoxNames.dailyStats);
    _measurementsBox = await Hive.openBox<Map>(HiveBoxNames.measurements);
    _workoutsBox = await Hive.openBox<Map>(HiveBoxNames.workouts);
    _nutritionBox = await Hive.openBox<Map>(HiveBoxNames.nutrition);
    _insightsBox = await Hive.openBox<Map>(HiveBoxNames.insights);
    _hydrationBox = await Hive.openBox<Map>(HiveBoxNames.hydration);
  }

  Box<Map> get dailyStats {
    assert(_dailyStatsBox != null, 'HiveService.init() has not been called.');
    return _dailyStatsBox!;
  }

  Box<Map> get measurements {
    assert(_measurementsBox != null, 'HiveService.init() has not been called.');
    return _measurementsBox!;
  }

  Box<Map> get workouts {
    assert(_workoutsBox != null, 'HiveService.init() has not been called.');
    return _workoutsBox!;
  }

  Box<Map> get nutrition {
    assert(_nutritionBox != null, 'HiveService.init() has not been called.');
    return _nutritionBox!;
  }

  Box<Map> get insights {
    assert(_insightsBox != null, 'HiveService.init() has not been called.');
    return _insightsBox!;
  }

  Box<Map> get hydration {
    assert(_hydrationBox != null, 'HiveService.init() has not been called.');
    return _hydrationBox!;
  }

  Future<void> close() async {
    await _dailyStatsBox?.close();
    await _measurementsBox?.close();
    await _workoutsBox?.close();
    await _nutritionBox?.close();
    await _insightsBox?.close();
    await _hydrationBox?.close();
  }

  /// Clear all data — called on logout to prevent cross-user data leaks.
  Future<void> clear() async {
    await _dailyStatsBox?.clear();
    await _measurementsBox?.clear();
    await _workoutsBox?.clear();
    await _nutritionBox?.clear();
    await _insightsBox?.clear();
    await _hydrationBox?.clear();
  }
}
