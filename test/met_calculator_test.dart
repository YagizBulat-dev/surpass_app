import 'package:flutter_test/flutter_test.dart';
import 'package:surpass_app/core/utils/met_calculator.dart';
import 'package:surpass_app/shared/models/user_model.dart';
import 'package:surpass_app/shared/models/workout_model.dart';

void main() {
  group('MetCalculator.calculate', () {
    test('MET, kilo, süre ve zorluk çarpanıyla kalori hesaplar', () {
      // 5.0 MET * 70 kg * 1 saat * 0.85 = 297.5 -> 298
      expect(
        MetCalculator.calculate(
          focus: TrainingFocus.calisthenics,
          weightKg: 70,
          durationMinutes: 60,
          difficulty: Difficulty.beginner,
        ),
        298,
      );
      // 6.0 MET * 80 kg * 0.75 saat * 1.0 = 360
      expect(
        MetCalculator.calculate(
          focus: TrainingFocus.bodybuilding,
          weightKg: 80,
          durationMinutes: 45,
          difficulty: Difficulty.intermediate,
        ),
        360,
      );
      // 5.5 MET * 70 kg * 0.5 saat * 1.2 = 231
      expect(
        MetCalculator.calculate(
          focus: TrainingFocus.hybrid,
          weightKg: 70,
          durationMinutes: 30,
          difficulty: Difficulty.advanced,
        ),
        231,
      );
    });

    test('süre veya kilo sıfır/negatifse 0 kalori döner', () {
      expect(
        MetCalculator.calculate(
          focus: TrainingFocus.hybrid,
          weightKg: 70,
          durationMinutes: 0,
          difficulty: Difficulty.intermediate,
        ),
        0,
      );
      expect(
        MetCalculator.calculate(
          focus: TrainingFocus.hybrid,
          weightKg: 0,
          durationMinutes: 30,
          difficulty: Difficulty.intermediate,
        ),
        0,
      );
      expect(
        MetCalculator.calculate(
          focus: TrainingFocus.hybrid,
          weightKg: -10,
          durationMinutes: -30,
          difficulty: Difficulty.intermediate,
        ),
        0,
      );
    });

    test('sonuç 50-1200 kcal aralığına kırpılır', () {
      // Çok kısa seans alt sınıra (50) çekilir.
      expect(
        MetCalculator.calculate(
          focus: TrainingFocus.calisthenics,
          weightKg: 50,
          durationMinutes: 1,
          difficulty: Difficulty.beginner,
        ),
        50,
      );
      // Çok uzun/ağır seans üst sınıra (1200) çekilir.
      expect(
        MetCalculator.calculate(
          focus: TrainingFocus.bodybuilding,
          weightKg: 200,
          durationMinutes: 600,
          difficulty: Difficulty.advanced,
        ),
        1200,
      );
    });
  });

  test('MetCalculator.intensityLabel zorluk etiketlerini döndürür', () {
    expect(MetCalculator.intensityLabel(Difficulty.beginner), 'Hafif');
    expect(MetCalculator.intensityLabel(Difficulty.intermediate), 'Orta');
    expect(MetCalculator.intensityLabel(Difficulty.advanced), 'Yoğun');
  });
}
