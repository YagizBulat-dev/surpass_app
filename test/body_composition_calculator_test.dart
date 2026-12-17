import 'package:flutter_test/flutter_test.dart';
import 'package:surpass_app/core/utils/body_composition_calculator.dart';
import 'package:surpass_app/shared/models/user_model.dart';

void main() {
  group('BodyCompositionCalculator.calculateBodyFatPercent', () {
    test('erkek US Navy formülüyle yüzde hesaplar', () {
      final result = BodyCompositionCalculator.calculateBodyFatPercent(
        gender: Gender.male,
        heightCm: 180,
        neckCm: 40,
        waistCm: 90,
      );
      expect(result, isNotNull);
      expect(result!, closeTo(18.46, 0.05));
    });

    test('kadın US Navy formülünde kalça ölçüsünü kullanır', () {
      final result = BodyCompositionCalculator.calculateBodyFatPercent(
        gender: Gender.female,
        heightCm: 180,
        neckCm: 40,
        waistCm: 90,
        hipCm: 95,
      );
      expect(result, isNotNull);
      expect(result!, closeTo(27.5, 0.1));
    });

    test('kadın için kalça ölçüsü yoksa null döner', () {
      expect(
        BodyCompositionCalculator.calculateBodyFatPercent(
          gender: Gender.female,
          heightCm: 180,
          neckCm: 40,
          waistCm: 90,
        ),
        isNull,
      );
    });

    test('geçersiz ölçülerde null döner', () {
      expect(
        BodyCompositionCalculator.calculateBodyFatPercent(
          gender: Gender.male,
          heightCm: 0,
          neckCm: 40,
          waistCm: 90,
        ),
        isNull,
      );
      expect(
        BodyCompositionCalculator.calculateBodyFatPercent(
          gender: Gender.male,
          heightCm: 180,
          neckCm: 90,
          waistCm: 80,
        ),
        isNull,
      );
    });

    test('other cinsiyeti erkek/kadın sonuçlarının ortalamasıdır', () {
      const male = 18.46;
      const female = 27.5;
      final maleExact = BodyCompositionCalculator.calculateBodyFatPercent(
        gender: Gender.male,
        heightCm: 180,
        neckCm: 40,
        waistCm: 90,
      )!;
      final femaleExact = BodyCompositionCalculator.calculateBodyFatPercent(
        gender: Gender.female,
        heightCm: 180,
        neckCm: 40,
        waistCm: 90,
        hipCm: 95,
      )!;
      final other = BodyCompositionCalculator.calculateBodyFatPercent(
        gender: Gender.other,
        heightCm: 180,
        neckCm: 40,
        waistCm: 90,
        hipCm: 95,
      );
      expect(other, isNotNull);
      expect(other!, closeTo((maleExact + femaleExact) / 2, 0.0001));
      expect(maleExact, closeTo(male, 0.05));
      expect(femaleExact, closeTo(female, 0.1));
    });

    test('other cinsiyeti kalça yoksa erkek sonucuna geri düşer', () {
      final male = BodyCompositionCalculator.calculateBodyFatPercent(
        gender: Gender.male,
        heightCm: 180,
        neckCm: 40,
        waistCm: 90,
      );
      final other = BodyCompositionCalculator.calculateBodyFatPercent(
        gender: Gender.other,
        heightCm: 180,
        neckCm: 40,
        waistCm: 90,
      );
      expect(other, male);
    });
  });

  group('BodyCompositionCalculator.classifyBodyFat', () {
    test('erkek 40 yaş altı sınıflandırma sınırları', () {
      String classify(double v) =>
          BodyCompositionCalculator.classifyBodyFat(v, Gender.male, 30);
      expect(classify(5.9), 'Essential Fat');
      expect(classify(6), 'Athletic');
      expect(classify(13.9), 'Athletic');
      expect(classify(14), 'Fitness');
      expect(classify(17.9), 'Fitness');
      expect(classify(18), 'Average');
      expect(classify(24.9), 'Average');
      expect(classify(25), 'Above Average');
    });

    test('erkek 40 yaş ve üstü sınıflandırma sınırları', () {
      String classify(double v) =>
          BodyCompositionCalculator.classifyBodyFat(v, Gender.male, 40);
      expect(classify(7.9), 'Essential Fat');
      expect(classify(8), 'Athletic');
      expect(classify(15.9), 'Athletic');
      expect(classify(16), 'Fitness');
      expect(classify(19.9), 'Fitness');
      expect(classify(20), 'Average');
      expect(classify(26.9), 'Average');
      expect(classify(27), 'Above Average');
    });

    test('kadın sınıflandırma sınırları yaşa göre değişir', () {
      String young(double v) =>
          BodyCompositionCalculator.classifyBodyFat(v, Gender.female, 25);
      String older(double v) =>
          BodyCompositionCalculator.classifyBodyFat(v, Gender.female, 45);
      expect(young(13.9), 'Essential Fat');
      expect(young(14), 'Athletic');
      expect(young(20.9), 'Athletic');
      expect(young(21), 'Fitness');
      expect(young(24.9), 'Fitness');
      expect(young(25), 'Average');
      expect(young(31.9), 'Average');
      expect(young(32), 'Above Average');

      expect(older(15.9), 'Essential Fat');
      expect(older(16), 'Athletic');
      expect(older(22.9), 'Athletic');
      expect(older(23), 'Fitness');
      expect(older(26.9), 'Fitness');
      expect(older(27), 'Average');
      expect(older(33.9), 'Average');
      expect(older(34), 'Above Average');
    });

    test('other cinsiyeti orta nokta sınırlarını kullanır', () {
      String classify(double v) =>
          BodyCompositionCalculator.classifyBodyFat(v, Gender.other, 30);
      expect(classify(9.9), 'Essential Fat');
      expect(classify(10), 'Athletic');
      expect(classify(17.4), 'Athletic');
      expect(classify(17.5), 'Fitness');
      expect(classify(21.4), 'Fitness');
      expect(classify(21.5), 'Average');
      expect(classify(28.4), 'Average');
      expect(classify(28.5), 'Above Average');
    });
  });

  group('BodyCompositionCalculator yağ/yavan kütle ve TDEE', () {
    test('lean ve fat mass hesaplanır', () {
      expect(
        BodyCompositionCalculator.calculateLeanMassKg(80, 20),
        closeTo(64, 0.0001),
      );
      expect(
        BodyCompositionCalculator.calculateFatMassKg(80, 20),
        closeTo(16, 0.0001),
      );
    });

    test('Mifflin-St Jeor TDEE cinsiyete göre hesaplanır', () {
      // Erkek BMR = 10*80 + 6.25*180 - 5*30 + 5 = 1780
      expect(
        BodyCompositionCalculator.calculateTDEE(
          gender: Gender.male,
          weightKg: 80,
          heightCm: 180,
          age: 30,
        ),
        closeTo(1780 * 1.55, 0.0001),
      );
      // Kadın BMR = 1614
      expect(
        BodyCompositionCalculator.calculateTDEE(
          gender: Gender.female,
          weightKg: 80,
          heightCm: 180,
          age: 30,
        ),
        closeTo(1614 * 1.55, 0.0001),
      );
      // Other BMR = (1780 + 1614) / 2 = 1697
      expect(
        BodyCompositionCalculator.calculateTDEE(
          gender: Gender.other,
          weightKg: 80,
          heightCm: 180,
          age: 30,
          activityLevel: 1.2,
        ),
        closeTo(1697 * 1.2, 0.0001),
      );
    });
  });
}
