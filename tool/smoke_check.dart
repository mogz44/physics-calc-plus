import 'dart:io';

import '../lib/engine/inference_engine.dart';
import '../lib/data/standard_quantities.dart';
import '../lib/data/standard_units.dart';
import '../lib/models/input_row_model.dart';
import '../lib/models/physics_quantity.dart';

int failures = 0;

void check(bool cond, String name) {
  if (cond) {
    print('PASS: $name');
  } else {
    failures++;
    print('FAIL: $name');
  }
}

void checkClose(double? actual, double expected, String name, [double tol = 1e-6]) {
  final ok = actual != null && (actual - expected).abs() <= tol * (expected.abs() < 1 ? 1 : expected.abs());
  check(ok, '$name (expected $expected, got $actual)');
}

InputRowModel row(String id, PhysicsQuantity q, double v, String unitId) =>
    InputRowModel(rowId: id, quantity: q, value: v, selectedUnit: StandardUnits.findUnit(q.id, unitId));

void main() {
  // ---- Existing tests (replicated from inference_engine_test.dart) ----
  var r = InferenceEngine().solve([
    row('1', StandardQuantities.force, 10, 'newton'),
    row('2', StandardQuantities.mass, 2, 'kg'),
  ]);
  checkClose(r.allKnownValues['accel_a'], 5, 'existing: F=10,m=2 -> a=5');
  check(r.steps.length == 1, 'existing: single step');

  r = InferenceEngine().solve([
    row('1', StandardQuantities.velocity, 72, 'km_h'),
    row('2', StandardQuantities.time, 5, 's'),
  ]);
  checkClose(r.allKnownValues['distance_d'], 100, 'existing: 72km/h,5s -> d=100');
  checkClose(r.allKnownValues['accel_a'], 4, 'existing: 72km/h,5s -> a=4');

  r = InferenceEngine().solve([
    row('1', StandardQuantities.mass, 2, 'kg'),
    row('2', StandardQuantities.velocity, 10, 'm_s'),
    row('3', StandardQuantities.time, 5, 's'),
  ]);
  checkClose(r.allKnownValues['energy_Ek'], 100, 'existing: Ek=100');
  checkClose(r.allKnownValues['momentum_p'], 20, 'existing: p=20');
  checkClose(r.allKnownValues['distance_d'], 50, 'existing: d=50');
  checkClose(r.allKnownValues['accel_a'], 2, 'existing: a=2');
  checkClose(r.allKnownValues['force_F'], 4, 'existing: F=4');
  checkClose(r.allKnownValues['work_W'], 200, 'existing: W=200');
  checkClose(r.allKnownValues['power_P'], 40, 'existing: P=40');
  check(r.steps.length >= 6, 'existing: >=6 steps');

  r = InferenceEngine().solve([
    row('1', StandardQuantities.distance, 100, 'm'),
    row('2', StandardQuantities.time, 0, 's'),
  ]);
  check(!r.allKnownValues.containsKey('velocity_v'), 'existing: t=0 no velocity');

  r = InferenceEngine().solve([
    row('1', StandardQuantities.force, 20, 'newton'),
    row('2', StandardQuantities.time, 3, 's'),
  ]);
  checkClose(r.allKnownValues['impulse_I'], 60, 'existing: impulse=60');

  r = InferenceEngine().solve([
    row('1', StandardQuantities.initialVelocity, 10, 'm_s'),
    row('2', StandardQuantities.acceleration, 2, 'm_s2'),
    row('3', StandardQuantities.time, 5, 's'),
  ]);
  checkClose(r.allKnownValues['velocity_v'], 20, 'existing: v=v0+at=20');
  checkClose(r.allKnownValues['distance_d'], 75, 'existing: d=75');

  // ---- Regression: CodeRabbit #1 (zero acceleration) ----
  r = InferenceEngine().solve([
    row('1', StandardQuantities.distance, 100, 'm'),
    row('2', StandardQuantities.time, 5, 's'),
    row('3', StandardQuantities.acceleration, 0, 'm_s2'),
  ]);
  checkClose(r.allKnownValues['velocity_v'], 20, 'CR1: a=0 keeps v=d/t=20');

  // ---- Regression: CodeRabbit #2 (circular context) ----
  r = InferenceEngine().solve([
    row('1', StandardQuantities.velocity, 10, 'm_s'),
    row('2', StandardQuantities.radius, 5, 'm'),
    row('3', StandardQuantities.time, 2, 's'),
    row('4', StandardQuantities.mass, 2, 'kg'),
  ]);
  checkClose(r.allKnownValues['accel_a'], 20, 'CR2: centripetal a=20');
  checkClose(r.allKnownValues['force_F'], 40, 'CR2: centripetal F=40');
  check(!r.allKnownValues.containsKey('distance_d'), 'CR2: no spurious distance');

  // ---- Regression: CodeRabbit #3 (v0 shortcut defers) ----
  r = InferenceEngine().solve([
    row('1', StandardQuantities.velocity, 20, 'm_s'),
    row('2', StandardQuantities.acceleration, 2, 'm_s2'),
    row('3', StandardQuantities.distance, 75, 'm'),
  ]);
  checkClose(r.allKnownValues['initialVelocity_v0'], 10, 'CR3: v0=10');
  checkClose(r.allKnownValues['time_t'], 5, 'CR3: t=5');

  // ---- Regression: CodeRabbit #4 (instantaneous vs average power) ----
  r = InferenceEngine().solve([
    row('1', StandardQuantities.mass, 2, 'kg'),
    row('2', StandardQuantities.initialVelocity, 10, 'm_s'),
    row('3', StandardQuantities.acceleration, 2, 'm_s2'),
    row('4', StandardQuantities.time, 5, 's'),
  ]);
  checkClose(r.allKnownValues['instantaneousPower_Pinst'], 80, 'CR4: pinst=80');
  checkClose(r.allKnownValues['work_W'], 300, 'CR4: W=300');
  checkClose(r.allKnownValues['power_P'], 60, 'CR4: pavg=60');

  // ---- Regression: CodeRabbit #5 (refraction context) ----
  r = InferenceEngine().solve([
    row('1', StandardQuantities.velocity, 10, 'm_s'),
  ]);
  check(!r.allKnownValues.containsKey('refractiveIndex_n'), 'CR5: mech v gives no n');

  r = InferenceEngine().solve([
    row('1', StandardQuantities.lightSpeed, 1.5e8, 'm_s'),
  ]);
  checkClose(r.allKnownValues['refractiveIndex_n'], 299792458.0 / 1.5e8, 'CR5: light speed gives n~2');

  // ---- Unflagged: wave speed separation ----
  r = InferenceEngine().solve([
    row('1', StandardQuantities.wavelength, 2, 'm'),
    row('2', StandardQuantities.frequency, 3, 'hertz'),
  ]);
  checkClose(r.allKnownValues['waveSpeed_v'], 6, 'wave: vspeed=6');
  check(!r.allKnownValues.containsKey('velocity_v'), 'wave: no mech velocity');

  r = InferenceEngine().solve([
    row('1', StandardQuantities.velocity, 10, 'm_s'),
    row('2', StandardQuantities.wavelength, 2, 'm'),
  ]);
  check(!r.allKnownValues.containsKey('frequency_f'), 'wave: mech v + lambda gives no f');

  // ---- Unflagged: radius split ----
  r = InferenceEngine().solve([
    row('1', StandardQuantities.mass, 2, 'kg'),
    row('2', StandardQuantities.secondMass, 3, 'kg'),
    row('3', StandardQuantities.radius, 5, 'm'),
  ]);
  check(!r.allKnownValues.containsKey('force_F'), 'radius split: circular r triggers no gravitation');

  r = InferenceEngine().solve([
    row('1', StandardQuantities.charge, 1e-6, 'coulomb'),
    row('2', StandardQuantities.secondCharge, 1e-6, 'coulomb'),
    row('3', StandardQuantities.chargeDistance, 1, 'm'),
  ]);
  checkClose(r.allKnownValues['force_F'], 8.9875517923e-3, 'radius split: coulomb F ok', 1e-6);

  // ---- Consistency check ----
  r = InferenceEngine().solve([
    row('1', StandardQuantities.initialVelocity, 10, 'm_s'),
    row('2', StandardQuantities.acceleration, 2, 'm_s2'),
    row('3', StandardQuantities.time, 5, 's'),
    row('4', StandardQuantities.distance, 100, 'm'),
  ]);
  check(r.hasConflicts, 'consistency: conflicts flagged');
  check(r.conflicts.any((c) => c.targetQuantityId == 'distance_d'), 'consistency: distance conflict present');
  checkClose(r.allKnownValues['distance_d'], 100, 'consistency: kept value');

  r = InferenceEngine().solve([
    row('1', StandardQuantities.initialVelocity, 10, 'm_s'),
    row('2', StandardQuantities.acceleration, 2, 'm_s2'),
    row('3', StandardQuantities.time, 5, 's'),
  ]);
  check(!r.hasConflicts, 'consistency: clean kinematics no conflicts. conflicts=${r.conflicts}');

  // ---- Regression: conductor length separate from displacement ----
  r = InferenceEngine().solve([
    row('1', StandardQuantities.magneticField, 2, 'tesla'),
    row('2', StandardQuantities.current, 3, 'ampere'),
    row('3', StandardQuantities.conductorLength, 4, 'm'),
  ]);
  checkClose(r.allKnownValues['force_F'], 24, 'CR8: wire force=24');
  check(!r.allKnownValues.containsKey('work_W'), 'CR8: no work from conductor length');
  check(!r.allKnownValues.containsKey('distance_d'), 'CR8: no displacement from conductor length');

  r = InferenceEngine().solve([
    row('1', StandardQuantities.resistivity, 2, 'ohm_m'),
    row('2', StandardQuantities.conductorLength, 4, 'm'),
    row('3', StandardQuantities.area, 8, 'm2'),
  ]);
  checkClose(r.allKnownValues['resistance_R'], 1, 'CR8: R=rho*L/A=1');
  check(!r.allKnownValues.containsKey('distance_d'), 'CR8: resistivity L not displacement');

  // ---- Regression: signed motion must not report false conflicts ----
  r = InferenceEngine().solve([
    row('1', StandardQuantities.initialVelocity, -10, 'm_s'),
    row('2', StandardQuantities.acceleration, 2, 'm_s2'),
    row('3', StandardQuantities.time, 3, 's'),
  ]);
  checkClose(r.allKnownValues['velocity_v'], -4, 'CR10: v=-4');
  checkClose(r.allKnownValues['distance_d'], -21, 'CR10: d=-21');
  check(!r.hasConflicts, 'CR10: signed motion has no conflicts. conflicts=${r.conflicts}');

  r = InferenceEngine().solve([
    row('1', StandardQuantities.initialVelocity, -10, 'm_s'),
    row('2', StandardQuantities.acceleration, 2, 'm_s2'),
    row('3', StandardQuantities.distance, -21, 'm'),
    row('4', StandardQuantities.velocity, 7, 'm_s'),
  ]);
  check(r.hasConflicts, 'CR10: magnitude mismatch still flagged');

  r = InferenceEngine().solve([
    row('1', StandardQuantities.mass, 2, 'kg'),
    row('2', StandardQuantities.initialVelocity, -10, 'm_s'),
    row('3', StandardQuantities.acceleration, 2, 'm_s2'),
    row('4', StandardQuantities.time, 3, 's'),
  ]);
  check(!r.hasConflicts, 'CR10: signed motion with mass has no conflicts. conflicts=${r.conflicts}');

  // ---- Regression: plate distance for E = V/d ----
  r = InferenceEngine().solve([
    row('1', StandardQuantities.voltage, 100, 'volt'),
    row('2', StandardQuantities.plateDistance, 0.5, 'm'),
  ]);
  checkClose(r.allKnownValues['electricField_E'], 200, 'CR9: E=V/d=200');

  r = InferenceEngine().solve([
    row('1', StandardQuantities.voltage, 100, 'volt'),
    row('2', StandardQuantities.distance, 5, 'm'),
  ]);
  check(!r.allKnownValues.containsKey('electricField_E'), 'CR9: mech distance gives no E');

  // ---- Regression: v0 from d, a, t ----
  r = InferenceEngine().solve([
    row('1', StandardQuantities.distance, 75, 'm'),
    row('2', StandardQuantities.acceleration, 2, 'm_s2'),
    row('3', StandardQuantities.time, 5, 's'),
  ]);
  checkClose(r.allKnownValues['initialVelocity_v0'], 10, 'CR7: d=75,a=2,t=5 gives v0=10');
  checkClose(r.allKnownValues['velocity_v'], 20, 'CR7: v=20');
  check(!r.hasConflicts, 'CR7: no conflicts. conflicts=${r.conflicts}');

  r = InferenceEngine().solve([
    row('1', StandardQuantities.acceleration, 2, 'm_s2'),
    row('2', StandardQuantities.time, 5, 's'),
  ]);
  checkClose(r.allKnownValues['velocity_v'], 10, 'CR7: without d, v=a*t shortcut kept');

  r = InferenceEngine().solve([
    row('1', StandardQuantities.distance, 75, 'm'),
    row('2', StandardQuantities.velocity, 20, 'm_s'),
    row('3', StandardQuantities.time, 5, 's'),
  ]);
  checkClose(r.allKnownValues['initialVelocity_v0'], 10, 'CR7b: d=75,v=20,t=5 gives v0=10');
  checkClose(r.allKnownValues['accel_a'], 2, 'CR7b: a=2');
  check(!r.hasConflicts, 'CR7b: no conflicts. conflicts=${r.conflicts}');

  // ---- Regression: power inverses in circular context ----
  r = InferenceEngine().solve([
    row('1', StandardQuantities.radius, 5, 'm'),
    row('2', StandardQuantities.velocity, 10, 'm_s'),
    row('3', StandardQuantities.instantaneousPower, 0, 'watt'),
  ]);
  check(!r.allKnownValues.containsKey('force_F'), 'CR6: circular P=0 gives no F');

  r = InferenceEngine().solve([
    row('1', StandardQuantities.radius, 5, 'm'),
    row('2', StandardQuantities.force, 4, 'newton'),
    row('3', StandardQuantities.instantaneousPower, 0, 'watt'),
  ]);
  check(!r.allKnownValues.containsKey('velocity_v'), 'CR6: circular P=0 gives no v');

  r = InferenceEngine().solve([
    row('1', StandardQuantities.velocity, 10, 'm_s'),
    row('2', StandardQuantities.instantaneousPower, 80, 'watt'),
  ]);
  checkClose(r.allKnownValues['force_F'], 8, 'CR6: linear P=80,v=10 gives F=8');

  // Full-catalog sweep: every formula on synthetic consistent inputs is
  // already covered above for the changed areas.
  print(failures == 0 ? 'ALL PASS' : '$failures FAILURES');
  if (failures > 0) exitCode = 1;
}
