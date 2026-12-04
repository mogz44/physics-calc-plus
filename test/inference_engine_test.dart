import 'package:flutter_test/flutter_test.dart';
import 'package:physics_calc/engine/inference_engine.dart';
import 'package:physics_calc/models/input_row_model.dart';
import 'package:physics_calc/data/standard_quantities.dart';
import 'package:physics_calc/data/standard_units.dart';

void main() {
  extraFormulaTests();
  group('InferenceEngine Tests', () {
    late InferenceEngine engine;

    setUp(() {
      engine = InferenceEngine();
    });

    test('Newton 2. Yasası tek adım çıkarımı (F = 10 N, m = 2 kg -> a = 5 m/s²)', () {
      final inputRows = [
        InputRowModel(
          rowId: '1',
          quantity: StandardQuantities.force,
          value: 10,
          selectedUnit: StandardUnits.findUnit('force_F', 'newton'),
        ),
        InputRowModel(
          rowId: '2',
          quantity: StandardQuantities.mass,
          value: 2,
          selectedUnit: StandardUnits.findUnit('mass_m', 'kg'),
        ),
      ];

      final result = engine.solve(inputRows);

      expect(result.allKnownValues.containsKey('accel_a'), isTrue);
      expect(result.allKnownValues['accel_a'], closeTo(5.0, 0.0001));
      expect(result.steps.length, 1);
      expect(result.steps.first.formula.targetQuantityId, 'accel_a');
    });

    test('Birim normalizasyonu ile çıkarım (v = 72 km/h, t = 5 s -> d = 100 m)', () {
      final inputRows = [
        InputRowModel(
          rowId: '1',
          quantity: StandardQuantities.velocity,
          value: 72, // 72 km/h = 20 m/s
          selectedUnit: StandardUnits.findUnit('velocity_v', 'km_h'),
        ),
        InputRowModel(
          rowId: '2',
          quantity: StandardQuantities.time,
          value: 5,
          selectedUnit: StandardUnits.findUnit('time_t', 's'),
        ),
      ];

      final result = engine.solve(inputRows);

      expect(result.allKnownValues.containsKey('distance_d'), isTrue);
      expect(result.allKnownValues['distance_d'], closeTo(100.0, 0.0001));
      // Ayrıca a = v / t = 20 / 5 = 4 m/s² de türetilmiş olmalı
      expect(result.allKnownValues['accel_a'], closeTo(4.0, 0.0001));
    });

    test('Çok adımlı zincirleme çıkarım testi (Mass, Velocity, Time verildiğinde)', () {
      final inputRows = [
        InputRowModel(
          rowId: '1',
          quantity: StandardQuantities.mass,
          value: 2,
          selectedUnit: StandardUnits.findUnit('mass_m', 'kg'),
        ),
        InputRowModel(
          rowId: '2',
          quantity: StandardQuantities.velocity,
          value: 10,
          selectedUnit: StandardUnits.findUnit('velocity_v', 'm_s'),
        ),
        InputRowModel(
          rowId: '3',
          quantity: StandardQuantities.time,
          value: 5,
          selectedUnit: StandardUnits.findUnit('time_t', 's'),
        ),
      ];

      final result = engine.solve(inputRows);

      // Beklenen türetimler:
      // Ek = 0.5 * 2 * 10^2 = 100 J
      // p = 2 * 10 = 20 kg·m/s
      // d = 10 * 5 = 50 m
      // a = 10 / 5 = 2 m/s²
      // F = 2 * 2 = 4 N
      // W = 4 * 50 = 200 J
      // P = 200 / 5 = 40 W
      expect(result.allKnownValues['energy_Ek'], closeTo(100.0, 0.0001));
      expect(result.allKnownValues['momentum_p'], closeTo(20.0, 0.0001));
      expect(result.allKnownValues['distance_d'], closeTo(50.0, 0.0001));
      expect(result.allKnownValues['accel_a'], closeTo(2.0, 0.0001));
      expect(result.allKnownValues['force_F'], closeTo(4.0, 0.0001));
      expect(result.allKnownValues['work_W'], closeTo(200.0, 0.0001));
      expect(result.allKnownValues['power_P'], closeTo(40.0, 0.0001));
      expect(result.steps.length, greaterThanOrEqualTo(6));
    });

    test('Sıfıra bölünme durumunda motor güvenle durmalı', () {
      final inputRows = [
        InputRowModel(
          rowId: '1',
          quantity: StandardQuantities.distance,
          value: 100,
          selectedUnit: StandardUnits.findUnit('distance_d', 'm'),
        ),
        InputRowModel(
          rowId: '2',
          quantity: StandardQuantities.time,
          value: 0, // Sıfır saniye
          selectedUnit: StandardUnits.findUnit('time_t', 's'),
        ),
      ];

      final result = engine.solve(inputRows);

      // v = d / t formülü time != 0 kontrolü nedeniyle çalışmamalı
      expect(result.allKnownValues.containsKey('velocity_v'), isFalse);
    });

    test('İtiş (Impulse) çıkarım testi (F = 20 N, t = 3 s -> I = 60 N·s)', () {
      final inputRows = [
        InputRowModel(
          rowId: '1',
          quantity: StandardQuantities.force,
          value: 20,
          selectedUnit: StandardUnits.findUnit('force_F', 'newton'),
        ),
        InputRowModel(
          rowId: '2',
          quantity: StandardQuantities.time,
          value: 3,
          selectedUnit: StandardUnits.findUnit('time_t', 's'),
        ),
      ];

      final result = engine.solve(inputRows);

      expect(result.allKnownValues.containsKey('impulse_I'), isTrue);
      expect(result.allKnownValues['impulse_I'], closeTo(60.0, 0.0001));
    });
  });
}

// Ek formül doğrulamaları (kinematik, elektrik, termodinamik, optik)
void extraFormulaTests() {
  group('Extended formulas', () {
    test('v = v0 + a t ve d = v0 t + 1/2 a t^2', () {
      final r = InferenceEngine().solve([
        InputRowModel(rowId: '1', quantity: StandardQuantities.initialVelocity, value: 10, selectedUnit: StandardUnits.findUnit('initialVelocity_v0', 'm_s')),
        InputRowModel(rowId: '2', quantity: StandardQuantities.acceleration, value: 2, selectedUnit: StandardUnits.findUnit('accel_a', 'm_s2')),
        InputRowModel(rowId: '3', quantity: StandardQuantities.time, value: 5, selectedUnit: StandardUnits.findUnit('time_t', 's')),
      ]);
      expect(r.allKnownValues['velocity_v'], closeTo(20, 1e-9));
      expect(r.allKnownValues['distance_d'], closeTo(75, 1e-9));
    });
  });

  group('Sabit hız kısayol korumaları (CodeRabbit regresyonları)', () {
    test('a=0 girildiğinde v=d/t hâlâ çalışır', () {
      final r = InferenceEngine().solve([
        InputRowModel(rowId: '1', quantity: StandardQuantities.distance, value: 100, selectedUnit: StandardUnits.findUnit('distance_d', 'm')),
        InputRowModel(rowId: '2', quantity: StandardQuantities.time, value: 5, selectedUnit: StandardUnits.findUnit('time_t', 's')),
        InputRowModel(rowId: '3', quantity: StandardQuantities.acceleration, value: 0, selectedUnit: StandardUnits.findUnit('accel_a', 'm_s2')),
      ]);
      expect(r.allKnownValues['velocity_v'], closeTo(20, 1e-9));
    });

    test('Dairesel harekette zaman verilmesi sonucu değiştirmez', () {
      final r = InferenceEngine().solve([
        InputRowModel(rowId: '1', quantity: StandardQuantities.velocity, value: 10, selectedUnit: StandardUnits.findUnit('velocity_v', 'm_s')),
        InputRowModel(rowId: '2', quantity: StandardQuantities.radius, value: 5, selectedUnit: StandardUnits.findUnit('radius_r', 'm')),
        InputRowModel(rowId: '3', quantity: StandardQuantities.time, value: 2, selectedUnit: StandardUnits.findUnit('time_t', 's')),
        InputRowModel(rowId: '4', quantity: StandardQuantities.mass, value: 2, selectedUnit: StandardUnits.findUnit('mass_m', 'kg')),
      ]);
      // Merkezcil ivme ve kuvvet korunmalı
      expect(r.allKnownValues['accel_a'], closeTo(20, 1e-9));
      expect(r.allKnownValues['force_F'], closeTo(40, 1e-9));
      // Doğrusal kısayollar devreye girmemeli
      expect(r.allKnownValues.containsKey('distance_d'), isFalse);
    });

    test('Yol verilmişse v0=0 kısayolu bekler (v=20, a=2, d=75)', () {
      final r = InferenceEngine().solve([
        InputRowModel(rowId: '1', quantity: StandardQuantities.velocity, value: 20, selectedUnit: StandardUnits.findUnit('velocity_v', 'm_s')),
        InputRowModel(rowId: '2', quantity: StandardQuantities.acceleration, value: 2, selectedUnit: StandardUnits.findUnit('accel_a', 'm_s2')),
        InputRowModel(rowId: '3', quantity: StandardQuantities.distance, value: 75, selectedUnit: StandardUnits.findUnit('distance_d', 'm')),
      ]);
      expect(r.allKnownValues['initialVelocity_v0'], closeTo(10, 1e-9));
      expect(r.allKnownValues['time_t'], closeTo(5, 1e-9));
    });
  });

  group('Anlık ve ortalama güç ayrımı (CodeRabbit regresyonu)', () {
    test('P=F·v anlık güce, P=W/t ortalama güce gider', () {
      final r = InferenceEngine().solve([
        InputRowModel(rowId: '1', quantity: StandardQuantities.mass, value: 2, selectedUnit: StandardUnits.findUnit('mass_m', 'kg')),
        InputRowModel(rowId: '2', quantity: StandardQuantities.initialVelocity, value: 10, selectedUnit: StandardUnits.findUnit('initialVelocity_v0', 'm_s')),
        InputRowModel(rowId: '3', quantity: StandardQuantities.acceleration, value: 2, selectedUnit: StandardUnits.findUnit('accel_a', 'm_s2')),
        InputRowModel(rowId: '4', quantity: StandardQuantities.time, value: 5, selectedUnit: StandardUnits.findUnit('time_t', 's')),
      ]);
      // v = 20 m/s, F = 4 N, d = 75 m, W = 300 J
      expect(r.allKnownValues['instantaneousPower_Pinst'], closeTo(80, 1e-9));
      expect(r.allKnownValues['work_W'], closeTo(300, 1e-9));
      expect(r.allKnownValues['power_P'], closeTo(60, 1e-9));
    });
  });

  group('Alanlara özel büyüklükler (CodeRabbit regresyonları)', () {
    test('Mekanik hız kırılma indisi türetmez', () {
      final r = InferenceEngine().solve([
        InputRowModel(rowId: '1', quantity: StandardQuantities.velocity, value: 10, selectedUnit: StandardUnits.findUnit('velocity_v', 'm_s')),
      ]);
      expect(r.allKnownValues.containsKey('refractiveIndex_n'), isFalse);
    });

    test('Ortamdaki ışık hızından kırılma indisi türetilir', () {
      final r = InferenceEngine().solve([
        InputRowModel(rowId: '1', quantity: StandardQuantities.lightSpeed, value: 1.5e8, selectedUnit: StandardUnits.findUnit('lightSpeed_v', 'm_s')),
      ]);
      expect(r.allKnownValues['refractiveIndex_n'], closeTo(299792458.0 / 1.5e8, 1e-6));
    });

    test('Dalga hızı mekanik hızı kirletmez (ve tersi)', () {
      final r = InferenceEngine().solve([
        InputRowModel(rowId: '1', quantity: StandardQuantities.wavelength, value: 2, selectedUnit: StandardUnits.findUnit('wavelength_lambda', 'm')),
        InputRowModel(rowId: '2', quantity: StandardQuantities.frequency, value: 3, selectedUnit: StandardUnits.findUnit('frequency_f', 'hertz')),
      ]);
      expect(r.allKnownValues['waveSpeed_v'], closeTo(6, 1e-9));
      expect(r.allKnownValues.containsKey('velocity_v'), isFalse);

      final r2 = InferenceEngine().solve([
        InputRowModel(rowId: '1', quantity: StandardQuantities.velocity, value: 10, selectedUnit: StandardUnits.findUnit('velocity_v', 'm_s')),
        InputRowModel(rowId: '2', quantity: StandardQuantities.wavelength, value: 2, selectedUnit: StandardUnits.findUnit('wavelength_lambda', 'm')),
      ]);
      expect(r2.allKnownValues.containsKey('frequency_f'), isFalse);
    });

    test('Dairesel yarıçap kütle çekimini tetiklemez', () {
      final r = InferenceEngine().solve([
        InputRowModel(rowId: '1', quantity: StandardQuantities.mass, value: 2, selectedUnit: StandardUnits.findUnit('mass_m', 'kg')),
        InputRowModel(rowId: '2', quantity: StandardQuantities.secondMass, value: 3, selectedUnit: StandardUnits.findUnit('secondMass_M', 'kg')),
        InputRowModel(rowId: '3', quantity: StandardQuantities.radius, value: 5, selectedUnit: StandardUnits.findUnit('radius_r', 'm')),
      ]);
      expect(r.allKnownValues.containsKey('force_F'), isFalse);
    });

    test('Coulomb kuvveti yükler arası uzaklıkla çalışır', () {
      final r = InferenceEngine().solve([
        InputRowModel(rowId: '1', quantity: StandardQuantities.charge, value: 1e-6, selectedUnit: StandardUnits.findUnit('charge_q', 'coulomb')),
        InputRowModel(rowId: '2', quantity: StandardQuantities.secondCharge, value: 1e-6, selectedUnit: StandardUnits.findUnit('secondCharge_Q2', 'coulomb')),
        InputRowModel(rowId: '3', quantity: StandardQuantities.chargeDistance, value: 1, selectedUnit: StandardUnits.findUnit('chargeDistance_r', 'm')),
      ]);
      expect(r.allKnownValues['force_F'], closeTo(8.9875517923e-3, 1e-9));
    });
  });

  group('v0 ve yol boşluğu (CodeRabbit regresyonu)', () {
    test('d=75, a=2, t=5 -> v0=10, v=20', () {
      final r = InferenceEngine().solve([
        InputRowModel(rowId: '1', quantity: StandardQuantities.distance, value: 75, selectedUnit: StandardUnits.findUnit('distance_d', 'm')),
        InputRowModel(rowId: '2', quantity: StandardQuantities.acceleration, value: 2, selectedUnit: StandardUnits.findUnit('accel_a', 'm_s2')),
        InputRowModel(rowId: '3', quantity: StandardQuantities.time, value: 5, selectedUnit: StandardUnits.findUnit('time_t', 's')),
      ]);
      expect(r.allKnownValues['initialVelocity_v0'], closeTo(10, 1e-9));
      expect(r.allKnownValues['velocity_v'], closeTo(20, 1e-9));
      expect(r.hasConflicts, isFalse);
    });

    test('d=75, v=20, t=5 -> v0=10, a=2 (a=v/t kısayolu bekler)', () {
      final r = InferenceEngine().solve([
        InputRowModel(rowId: '1', quantity: StandardQuantities.distance, value: 75, selectedUnit: StandardUnits.findUnit('distance_d', 'm')),
        InputRowModel(rowId: '2', quantity: StandardQuantities.velocity, value: 20, selectedUnit: StandardUnits.findUnit('velocity_v', 'm_s')),
        InputRowModel(rowId: '3', quantity: StandardQuantities.time, value: 5, selectedUnit: StandardUnits.findUnit('time_t', 's')),
      ]);
      expect(r.allKnownValues['initialVelocity_v0'], closeTo(10, 1e-9));
      expect(r.allKnownValues['accel_a'], closeTo(2, 1e-9));
      expect(r.hasConflicts, isFalse);
    });

    test('Yol yokken a=2, t=5 -> v=10 kısayolu çalışır', () {
      final r = InferenceEngine().solve([
        InputRowModel(rowId: '1', quantity: StandardQuantities.acceleration, value: 2, selectedUnit: StandardUnits.findUnit('accel_a', 'm_s2')),
        InputRowModel(rowId: '2', quantity: StandardQuantities.time, value: 5, selectedUnit: StandardUnits.findUnit('time_t', 's')),
      ]);
      expect(r.allKnownValues['velocity_v'], closeTo(10, 1e-9));
    });
  });

  group('İletken uzunluğu ayrı büyüklük (CodeRabbit regresyonu)', () {
    test('B=2, I=3, L=4 -> F=24 ama mekanik iş türetilmez', () {
      final r = InferenceEngine().solve([
        InputRowModel(rowId: '1', quantity: StandardQuantities.magneticField, value: 2, selectedUnit: StandardUnits.findUnit('magneticField_B', 'tesla')),
        InputRowModel(rowId: '2', quantity: StandardQuantities.current, value: 3, selectedUnit: StandardUnits.findUnit('current_I', 'ampere')),
        InputRowModel(rowId: '3', quantity: StandardQuantities.conductorLength, value: 4, selectedUnit: StandardUnits.findUnit('conductorLength_L', 'm')),
      ]);
      expect(r.allKnownValues['force_F'], closeTo(24, 1e-9));
      expect(r.allKnownValues.containsKey('work_W'), isFalse);
      expect(r.allKnownValues.containsKey('distance_d'), isFalse);
    });

    test('Özdirenç uzunluğu mekanik yol sayılmaz (R=ρL/A)', () {
      final r = InferenceEngine().solve([
        InputRowModel(rowId: '1', quantity: StandardQuantities.resistivity, value: 2, selectedUnit: StandardUnits.findUnit('resistivity_rho_e', 'ohm_m')),
        InputRowModel(rowId: '2', quantity: StandardQuantities.conductorLength, value: 4, selectedUnit: StandardUnits.findUnit('conductorLength_L', 'm')),
        InputRowModel(rowId: '3', quantity: StandardQuantities.area, value: 8, selectedUnit: StandardUnits.findUnit('area_A', 'm2')),
      ]);
      expect(r.allKnownValues['resistance_R'], closeTo(1, 1e-9));
      expect(r.allKnownValues.containsKey('distance_d'), isFalse);
    });
  });

  group('Plakalar arası uzaklık ayrı büyüklük (E=V/d)', () {
    test('V=100, d=0.5 -> E=200, mekanik yol türetilmez', () {
      final r = InferenceEngine().solve([
        InputRowModel(rowId: '1', quantity: StandardQuantities.voltage, value: 100, selectedUnit: StandardUnits.findUnit('voltage_V', 'volt')),
        InputRowModel(rowId: '2', quantity: StandardQuantities.plateDistance, value: 0.5, selectedUnit: StandardUnits.findUnit('plateDistance_d', 'm')),
      ]);
      expect(r.allKnownValues['electricField_E'], closeTo(200, 1e-9));
    });

    test('Mekanik yol elektrik alan türetmez', () {
      final r = InferenceEngine().solve([
        InputRowModel(rowId: '1', quantity: StandardQuantities.voltage, value: 100, selectedUnit: StandardUnits.findUnit('voltage_V', 'volt')),
        InputRowModel(rowId: '2', quantity: StandardQuantities.distance, value: 5, selectedUnit: StandardUnits.findUnit('distance_d', 'm')),
      ]);
      expect(r.allKnownValues.containsKey('electricField_E'), isFalse);
    });
  });

  group('Güç tersleri dairesel bağlamda (CodeRabbit regresyonu)', () {
    test('r=5, v=10, Pinst=0 merkezcil kuvveti 0 yapmaz', () {
      final r = InferenceEngine().solve([
        InputRowModel(rowId: '1', quantity: StandardQuantities.radius, value: 5, selectedUnit: StandardUnits.findUnit('radius_r', 'm')),
        InputRowModel(rowId: '2', quantity: StandardQuantities.velocity, value: 10, selectedUnit: StandardUnits.findUnit('velocity_v', 'm_s')),
        InputRowModel(rowId: '3', quantity: StandardQuantities.instantaneousPower, value: 0, selectedUnit: StandardUnits.findUnit('instantaneousPower_Pinst', 'watt')),
      ]);
      expect(r.allKnownValues.containsKey('force_F'), isFalse);
    });

    test('Dairesel bağlamda P=0 ve F verilince hız türetilmez', () {
      final r = InferenceEngine().solve([
        InputRowModel(rowId: '1', quantity: StandardQuantities.radius, value: 5, selectedUnit: StandardUnits.findUnit('radius_r', 'm')),
        InputRowModel(rowId: '2', quantity: StandardQuantities.force, value: 4, selectedUnit: StandardUnits.findUnit('force_F', 'newton')),
        InputRowModel(rowId: '3', quantity: StandardQuantities.instantaneousPower, value: 0, selectedUnit: StandardUnits.findUnit('instantaneousPower_Pinst', 'watt')),
      ]);
      expect(r.allKnownValues.containsKey('velocity_v'), isFalse);
    });

    test('Doğrusal harekette P ve v verilince F hâlâ bulunur', () {
      final r = InferenceEngine().solve([
        InputRowModel(rowId: '1', quantity: StandardQuantities.velocity, value: 10, selectedUnit: StandardUnits.findUnit('velocity_v', 'm_s')),
        InputRowModel(rowId: '2', quantity: StandardQuantities.instantaneousPower, value: 80, selectedUnit: StandardUnits.findUnit('instantaneousPower_Pinst', 'watt')),
      ]);
      expect(r.allKnownValues['force_F'], closeTo(8, 1e-9));
    });
  });

  group('Tutarlılık denetimi', () {
    test('Tutarsız girdiler çelişki olarak işaretlenir (v0=10, a=2, t=5, d=100)', () {
      // v0=10, a=2, t=5 için gerçek yol 75 m'dir
      final r = InferenceEngine().solve([
        InputRowModel(rowId: '1', quantity: StandardQuantities.initialVelocity, value: 10, selectedUnit: StandardUnits.findUnit('initialVelocity_v0', 'm_s')),
        InputRowModel(rowId: '2', quantity: StandardQuantities.acceleration, value: 2, selectedUnit: StandardUnits.findUnit('accel_a', 'm_s2')),
        InputRowModel(rowId: '3', quantity: StandardQuantities.time, value: 5, selectedUnit: StandardUnits.findUnit('time_t', 's')),
        InputRowModel(rowId: '4', quantity: StandardQuantities.distance, value: 100, selectedUnit: StandardUnits.findUnit('distance_d', 'm')),
      ]);
      expect(r.hasConflicts, isTrue);
      expect(
        r.conflicts.any((c) => c.targetQuantityId == 'distance_d'),
        isTrue,
      );
      // Mevcut değerler korunur
      expect(r.allKnownValues['distance_d'], closeTo(100, 1e-9));
    });

    test('Negatif işaretli hareket sahte çelişki üretmez (v0=-10, a=2, t=3)', () {
      final r = InferenceEngine().solve([
        InputRowModel(rowId: '1', quantity: StandardQuantities.initialVelocity, value: -10, selectedUnit: StandardUnits.findUnit('initialVelocity_v0', 'm_s')),
        InputRowModel(rowId: '2', quantity: StandardQuantities.acceleration, value: 2, selectedUnit: StandardUnits.findUnit('accel_a', 'm_s2')),
        InputRowModel(rowId: '3', quantity: StandardQuantities.time, value: 3, selectedUnit: StandardUnits.findUnit('time_t', 's')),
      ]);
      expect(r.allKnownValues['velocity_v'], closeTo(-4, 1e-9));
      expect(r.allKnownValues['distance_d'], closeTo(-21, 1e-9));
      expect(r.hasConflicts, isFalse);
    });

    test('Kütle de verilince (kinetik enerji tersi) sahte çelişki çıkmaz', () {
      final r = InferenceEngine().solve([
        InputRowModel(rowId: '1', quantity: StandardQuantities.mass, value: 2, selectedUnit: StandardUnits.findUnit('mass_m', 'kg')),
        InputRowModel(rowId: '2', quantity: StandardQuantities.initialVelocity, value: -10, selectedUnit: StandardUnits.findUnit('initialVelocity_v0', 'm_s')),
        InputRowModel(rowId: '3', quantity: StandardQuantities.acceleration, value: 2, selectedUnit: StandardUnits.findUnit('accel_a', 'm_s2')),
        InputRowModel(rowId: '4', quantity: StandardQuantities.time, value: 3, selectedUnit: StandardUnits.findUnit('time_t', 's')),
      ]);
      expect(r.hasConflicts, isFalse);
    });

    test('Büyüklük farkı olan işaretli girdiler hâlâ çelişki sayılır', () {
      // v0=-10, a=2, d=-21 ile v=7 büyüklükçe uyuşmaz (gerçek v=4)
      final r = InferenceEngine().solve([
        InputRowModel(rowId: '1', quantity: StandardQuantities.initialVelocity, value: -10, selectedUnit: StandardUnits.findUnit('initialVelocity_v0', 'm_s')),
        InputRowModel(rowId: '2', quantity: StandardQuantities.acceleration, value: 2, selectedUnit: StandardUnits.findUnit('accel_a', 'm_s2')),
        InputRowModel(rowId: '3', quantity: StandardQuantities.distance, value: -21, selectedUnit: StandardUnits.findUnit('distance_d', 'm')),
        InputRowModel(rowId: '4', quantity: StandardQuantities.velocity, value: 7, selectedUnit: StandardUnits.findUnit('velocity_v', 'm_s')),
      ]);
      expect(r.hasConflicts, isTrue);
    });

    test('Tutarlı kinematik zincirinde çelişki çıkmaz', () {
      final r = InferenceEngine().solve([
        InputRowModel(rowId: '1', quantity: StandardQuantities.initialVelocity, value: 10, selectedUnit: StandardUnits.findUnit('initialVelocity_v0', 'm_s')),
        InputRowModel(rowId: '2', quantity: StandardQuantities.acceleration, value: 2, selectedUnit: StandardUnits.findUnit('accel_a', 'm_s2')),
        InputRowModel(rowId: '3', quantity: StandardQuantities.time, value: 5, selectedUnit: StandardUnits.findUnit('time_t', 's')),
      ]);
      expect(r.hasConflicts, isFalse);
    });
  });
}
