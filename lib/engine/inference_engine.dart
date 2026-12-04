import '../data/standard_formulas.dart';
import '../models/formula.dart';
import '../models/inference_conflict.dart';
import '../models/inference_result.dart';
import '../models/inference_step.dart';
import '../models/input_row_model.dart';

/// Physics Calc+ Çıkarım Motoru (Inference Engine).
/// Bilinen büyüklükleri ve açık türevli formülleri kullanarak zincirleme
/// bir çıkarım ağı kurar ve türetilebilen tüm değerleri adım adım çözer.
class InferenceEngine {
  final List<Formula> formulas;

  InferenceEngine({List<Formula>? formulas})
      : formulas = formulas ?? StandardFormulas.all;

  /// Kullanıcının girdiği satırları alır, normalize eder ve çıkarım döngüsünü işletir.
  InferenceResult solve(List<InputRowModel> inputRows) {
    // 1. Geçerli kullanıcı girdilerini al ve SI birimlerine dönüştür
    final Map<String, double> knownValues = {};
    final Set<String> userQuantityIds = {};
    for (final row in inputRows) {
      if (row.isValid) {
        final qId = row.quantity!.id;
        final siVal = row.normalizedSiValue!;
        knownValues[qId] = siVal;
        userQuantityIds.add(qId);
      }
    }

    final initialValues = Map<String, double>.from(knownValues);
    final List<InferenceStep> steps = [];
    final List<String> newlyDerivedIds = [];

    bool newDataFound = true;
    int maxIterations = 100; // Sonsuz döngü koruması
    int stepCounter = 1;

    // 2. Zincirleme çıkarım döngüsü
    while (newDataFound && maxIterations > 0) {
      newDataFound = false;
      maxIterations--;

      for (final formula in formulas) {
        // Hedef büyüklük zaten biliniyorsa hesaplamaya gerek yok
        if (knownValues.containsKey(formula.targetQuantityId)) {
          continue;
        }

        // Formül için gereken tüm girdiler bilinenler arasında var mı?
        final bool hasAllInputs = formula.requiredQuantityIds.every(
          (reqId) => knownValues.containsKey(reqId),
        );

        if (!hasAllInputs) {
          continue;
        }

        // Kısıt / matematiksel geçerlilik kontrolü (Sıfıra bölünme, negatif karekök vb.)
        if (formula.isValid(knownValues, userQuantityIds)) {
          final double calculated = formula.calculate(knownValues);

          // Sayısal geçerlilik kontrolü (NaN veya Infinite değilse)
          if (!calculated.isNaN && !calculated.isInfinite) {
            knownValues[formula.targetQuantityId] = calculated;
            newlyDerivedIds.add(formula.targetQuantityId);

            steps.add(InferenceStep(
              stepIndex: stepCounter++,
              formula: formula,
              targetQuantityId: formula.targetQuantityId,
              calculatedValue: calculated,
              usedInputs: {
                for (final id in formula.requiredQuantityIds)
                  id: knownValues[id]!,
              },
            ));

            // Yeni bir veri bulunduğundan döngü devam etmeli
            newDataFound = true;
          }
        }
      }
    }

    // 3. Tutarlılık denetimi: hedefi zaten bilinen formülleri yeniden
    // hesapla; sonuç kayıtlı değerle uyuşmuyorsa çelişki olarak raporla
    // (mevcut değer korunur, üzerine yazılmaz).
    final List<InferenceConflict> conflicts = [];
    for (final formula in formulas) {
      final existing = knownValues[formula.targetQuantityId];
      if (existing == null) continue;

      final bool hasAllInputs = formula.requiredQuantityIds.every(
        (reqId) => knownValues.containsKey(reqId),
      );
      if (!hasAllInputs) continue;
      if (!formula.isValid(knownValues, userQuantityIds)) continue;

      final double candidate = formula.calculate(knownValues);
      if (candidate.isNaN || candidate.isInfinite) continue;

      // Karekökle bulunan ters formüller yalnızca pozitif kökü verir; kayıtlı
      // değer işaretli (negatif hareket) olabilir. Bu formüllerde yalnızca
      // büyüklük karşılaştırılır, işaret farkı çelişki sayılmaz.
      final bool signAgnostic = _signAgnosticFormulaIds.contains(formula.id);
      final bool matches = signAgnostic
          ? _valuesMatch(existing.abs(), candidate.abs())
          : _valuesMatch(existing, candidate);

      if (!matches) {
        conflicts.add(InferenceConflict(
          formulaId: formula.id,
          targetQuantityId: formula.targetQuantityId,
          existingValue: existing,
          alternativeValue: candidate,
        ));
      }
    }

    return InferenceResult(
      initialKnownValues: initialValues,
      allKnownValues: knownValues,
      steps: steps,
      newlyDerivedQuantityIds: newlyDerivedIds,
      conflicts: conflicts,
    );
  }

  /// Pozitif karekök döndüren ve hedefi işaretli olabilen (hız, akım, gerilim)
  /// formüller: işaret farkı çelişki sayılmaz.
  static const Set<String> _signAgnosticFormulaIds = {
    'kinematics_v0_from_vad',
    'kinematics_vel_from_v0ad',
    'kinetic_energy_velocity',
    'centripetal_velocity',
    'electric_current_from_PR',
    'electric_voltage_from_PR',
    'voltage_from_EC',
  };

  /// Kayan nokta türetim zincirlerindeki birikimli hataya toleranslı eşitlik.
  static bool _valuesMatch(double a, double b) {
    final double scale = a.abs() > b.abs() ? a.abs() : b.abs();
    return (a - b).abs() <= 1e-6 * scale + 1e-12;
  }
}
