import '../models/physics_unit.dart';

/// Tüm fiziksel büyüklüklerin SI taban birimleri ve alternatif birimleri (TR/EN destekli).
class StandardUnits {
  StandardUnits._();

  // --- UZUNLUK / YOL (distance_d) ---
  static final distanceUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'm', quantityId: 'distance_d', name: 'Metre', nameEn: 'Meter', symbol: 'm', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'km', quantityId: 'distance_d', name: 'Kilometre', nameEn: 'Kilometer', symbol: 'km', factorToSi: 1000.0),
    PhysicsUnit.linear(id: 'cm', quantityId: 'distance_d', name: 'Santimetre', nameEn: 'Centimeter', symbol: 'cm', factorToSi: 0.01),
    PhysicsUnit.linear(id: 'mm', quantityId: 'distance_d', name: 'Milimetre', nameEn: 'Millimeter', symbol: 'mm', factorToSi: 0.001),
    PhysicsUnit.linear(id: 'mile', quantityId: 'distance_d', name: 'Mil', nameEn: 'Mile', symbol: 'mi', factorToSi: 1609.344),
    PhysicsUnit.linear(id: 'foot', quantityId: 'distance_d', name: 'Fit', nameEn: 'Foot', symbol: 'ft', factorToSi: 0.3048),
    PhysicsUnit.linear(id: 'inch', quantityId: 'distance_d', name: 'İnç', nameEn: 'Inch', symbol: 'in', factorToSi: 0.0254),
  ];

  // --- ZAMAN (time_t) ---
  static final timeUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 's', quantityId: 'time_t', name: 'Saniye', nameEn: 'Second', symbol: 's', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'min', quantityId: 'time_t', name: 'Dakika', nameEn: 'Minute', symbol: 'min', factorToSi: 60.0),
    PhysicsUnit.linear(id: 'h', quantityId: 'time_t', name: 'Saat', nameEn: 'Hour', symbol: 'h', factorToSi: 3600.0),
    PhysicsUnit.linear(id: 'ms', quantityId: 'time_t', name: 'Milisaniye', nameEn: 'Millisecond', symbol: 'ms', factorToSi: 0.001),
    PhysicsUnit.linear(id: 'day', quantityId: 'time_t', name: 'Gün', nameEn: 'Day', symbol: 'd', factorToSi: 86400.0),
  ];

  // --- HIZ (velocity_v) ---
  static final velocityUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'm_s', quantityId: 'velocity_v', name: 'Metre / Saniye', nameEn: 'Meter / Second', symbol: 'm/s', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'km_h', quantityId: 'velocity_v', name: 'Kilometre / Saat', nameEn: 'Kilometer / Hour', symbol: 'km/h', factorToSi: 1.0 / 3.6),
    PhysicsUnit.linear(id: 'mph', quantityId: 'velocity_v', name: 'Mil / Saat', nameEn: 'Miles / Hour', symbol: 'mph', factorToSi: 0.44704),
    PhysicsUnit.linear(id: 'knot', quantityId: 'velocity_v', name: 'Knot (Deniz Mili/s)', nameEn: 'Knot', symbol: 'kn', factorToSi: 0.514444),
    PhysicsUnit.linear(id: 'ft_s', quantityId: 'velocity_v', name: 'Fit / Saniye', nameEn: 'Foot / Second', symbol: 'ft/s', factorToSi: 0.3048),
  ];

  // --- İVME & YERÇEKİMİ (accel_a & gravity_g) ---
  static final accelerationUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'm_s2', quantityId: 'accel_a', name: 'Metre / Saniye²', nameEn: 'Meter / Second²', symbol: 'm/s²', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'km_h2', quantityId: 'accel_a', name: 'Kilometre / Saat²', nameEn: 'Kilometer / Hour²', symbol: 'km/h²', factorToSi: 1.0 / 12960.0),
    PhysicsUnit.linear(id: 'g_force', quantityId: 'accel_a', name: 'Standart Yerçekimi (g)', nameEn: 'Standard Gravity (g)', symbol: 'g', factorToSi: 9.80665),
    PhysicsUnit.linear(id: 'ft_s2', quantityId: 'accel_a', name: 'Fit / Saniye²', nameEn: 'Foot / Second²', symbol: 'ft/s²', factorToSi: 0.3048),
  ];

  static final gravityUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'm_s2', quantityId: 'gravity_g', name: 'Metre / Saniye²', nameEn: 'Meter / Second²', symbol: 'm/s²', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'ft_s2', quantityId: 'gravity_g', name: 'Fit / Saniye²', nameEn: 'Foot / Second²', symbol: 'ft/s²', factorToSi: 0.3048),
  ];

  // --- KÜTLE (mass_m) ---
  static final massUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'kg', quantityId: 'mass_m', name: 'Kilogram', nameEn: 'Kilogram', symbol: 'kg', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'g', quantityId: 'mass_m', name: 'Gram', nameEn: 'Gram', symbol: 'g', factorToSi: 0.001),
    PhysicsUnit.linear(id: 'mg', quantityId: 'mass_m', name: 'Miligram', nameEn: 'Milligram', symbol: 'mg', factorToSi: 0.000001),
    PhysicsUnit.linear(id: 'tonne', quantityId: 'mass_m', name: 'Ton (Metrik)', nameEn: 'Metric Ton', symbol: 't', factorToSi: 1000.0),
    PhysicsUnit.linear(id: 'lb', quantityId: 'mass_m', name: 'Pound (Libre)', nameEn: 'Pound', symbol: 'lb', factorToSi: 0.45359237),
    PhysicsUnit.linear(id: 'oz', quantityId: 'mass_m', name: 'Ons', nameEn: 'Ounce', symbol: 'oz', factorToSi: 0.02834952),
  ];

  // --- KUVVET & AĞIRLIK (force_F & weight_W) ---
  static final forceUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'newton', quantityId: 'force_F', name: 'Newton', nameEn: 'Newton', symbol: 'N', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'kN', quantityId: 'force_F', name: 'Kilonewton', nameEn: 'Kilonewton', symbol: 'kN', factorToSi: 1000.0),
    PhysicsUnit.linear(id: 'dyne', quantityId: 'force_F', name: 'Din', nameEn: 'Dyne', symbol: 'dyn', factorToSi: 1e-5),
    PhysicsUnit.linear(id: 'lbf', quantityId: 'force_F', name: 'Pound-Kuvvet', nameEn: 'Pound-Force', symbol: 'lbf', factorToSi: 4.448222),
    PhysicsUnit.linear(id: 'kgf', quantityId: 'force_F', name: 'Kilogram-Kuvvet', nameEn: 'Kilogram-Force', symbol: 'kgf', factorToSi: 9.80665),
  ];

  static final weightUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'newton', quantityId: 'weight_W', name: 'Newton', nameEn: 'Newton', symbol: 'N', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'kN', quantityId: 'weight_W', name: 'Kilonewton', nameEn: 'Kilonewton', symbol: 'kN', factorToSi: 1000.0),
    PhysicsUnit.linear(id: 'kgf', quantityId: 'weight_W', name: 'Kilogram-Kuvvet', nameEn: 'Kilogram-Force', symbol: 'kgf', factorToSi: 9.80665),
    PhysicsUnit.linear(id: 'lbf', quantityId: 'weight_W', name: 'Pound-Kuvvet', nameEn: 'Pound-Force', symbol: 'lbf', factorToSi: 4.448222),
  ];

  // --- ENERJİ & İŞ (work_W, energy_Ek, energy_Ep) ---
  static List<PhysicsUnit> _createEnergyUnits(String qId) => [
    PhysicsUnit.linear(id: 'joule', quantityId: qId, name: 'Joule', nameEn: 'Joule', symbol: 'J', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'kJ', quantityId: qId, name: 'Kilojoule', nameEn: 'Kilojoule', symbol: 'kJ', factorToSi: 1000.0),
    PhysicsUnit.linear(id: 'cal', quantityId: qId, name: 'Kalori', nameEn: 'Calorie', symbol: 'cal', factorToSi: 4.184),
    PhysicsUnit.linear(id: 'kcal', quantityId: qId, name: 'Kilokalori', nameEn: 'Kilocalorie', symbol: 'kcal', factorToSi: 4184.0),
    PhysicsUnit.linear(id: 'Wh', quantityId: qId, name: 'Watt-saat', nameEn: 'Watt-hour', symbol: 'Wh', factorToSi: 3600.0),
    PhysicsUnit.linear(id: 'kWh', quantityId: qId, name: 'Kilowatt-saat', nameEn: 'Kilowatt-hour', symbol: 'kWh', factorToSi: 3.6e6),
    PhysicsUnit.linear(id: 'eV', quantityId: qId, name: 'Elektronvolt', nameEn: 'Electronvolt', symbol: 'eV', factorToSi: 1.602176634e-19),
  ];

  static final workUnits = _createEnergyUnits('work_W');
  static final kineticEnergyUnits = _createEnergyUnits('energy_Ek');
  static final potentialEnergyUnits = _createEnergyUnits('energy_Ep');

  // --- GÜÇ (power_P) ---
  static List<PhysicsUnit> _createPowerUnitsFor(String qId) => [
    PhysicsUnit.linear(id: 'watt', quantityId: qId, name: 'Watt', nameEn: 'Watt', symbol: 'W', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'kW', quantityId: qId, name: 'Kilowatt', nameEn: 'Kilowatt', symbol: 'kW', factorToSi: 1000.0),
    PhysicsUnit.linear(id: 'MW', quantityId: qId, name: 'Megawatt', nameEn: 'Megawatt', symbol: 'MW', factorToSi: 1e6),
    PhysicsUnit.linear(id: 'hp_metric', quantityId: qId, name: 'Beygir Gücü (Metrik BG)', nameEn: 'Metric Horsepower', symbol: 'BG', factorToSi: 735.49875),
    PhysicsUnit.linear(id: 'hp_imperial', quantityId: qId, name: 'Horsepower (hp)', nameEn: 'Horsepower (hp)', symbol: 'hp', factorToSi: 745.69987),
  ];

  static final powerUnits = _createPowerUnitsFor('power_P');

  // --- ANLIK GÜÇ (instantaneousPower_Pinst) ---
  static final instantaneousPowerUnits = _createPowerUnitsFor('instantaneousPower_Pinst');

  // --- BASINÇ (pressure_P) ---
  static final pressureUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'pascal', quantityId: 'pressure_P', name: 'Pascal', nameEn: 'Pascal', symbol: 'Pa', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'kPa', quantityId: 'pressure_P', name: 'Kilopascal', nameEn: 'Kilopascal', symbol: 'kPa', factorToSi: 1000.0),
    PhysicsUnit.linear(id: 'bar', quantityId: 'pressure_P', name: 'Bar', nameEn: 'Bar', symbol: 'bar', factorToSi: 100000.0),
    PhysicsUnit.linear(id: 'mbar', quantityId: 'pressure_P', name: 'Milibar', nameEn: 'Millibar', symbol: 'mbar', factorToSi: 100.0),
    PhysicsUnit.linear(id: 'atm', quantityId: 'pressure_P', name: 'Atmosfer', nameEn: 'Atmosphere', symbol: 'atm', factorToSi: 101325.0),
    PhysicsUnit.linear(id: 'psi', quantityId: 'pressure_P', name: 'PSI (Pound/sq in)', nameEn: 'PSI', symbol: 'psi', factorToSi: 6894.757),
    PhysicsUnit.linear(id: 'mmHg', quantityId: 'pressure_P', name: 'Milimetre Cıva (Torr)', nameEn: 'Millimeter of Mercury (Torr)', symbol: 'mmHg', factorToSi: 133.322),
  ];

  // --- MOMENTUM (momentum_p) ---
  static final momentumUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'kg_m_s', quantityId: 'momentum_p', name: 'kg·m/s', nameEn: 'kg·m/s', symbol: 'kg·m/s', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'N_s', quantityId: 'momentum_p', name: 'Newton·saniye', nameEn: 'Newton·second', symbol: 'N·s', factorToSi: 1.0),
    PhysicsUnit.linear(id: 'g_cm_s', quantityId: 'momentum_p', name: 'g·cm/s', nameEn: 'g·cm/s', symbol: 'g·cm/s', factorToSi: 1e-5),
  ];

  // --- İTİŞ / İMPULS (impulse_I) ---
  static final impulseUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'N_s_impulse', quantityId: 'impulse_I', name: 'Newton·saniye', nameEn: 'Newton·second', symbol: 'N·s', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'kg_m_s_impulse', quantityId: 'impulse_I', name: 'kg·m/s', nameEn: 'kg·m/s', symbol: 'kg·m/s', factorToSi: 1.0),
    PhysicsUnit.linear(id: 'kN_s_impulse', quantityId: 'impulse_I', name: 'Kilonewton·saniye', nameEn: 'Kilonewton·second', symbol: 'kN·s', factorToSi: 1000.0),
  ];

  // --- ALAN (area_A) ---
  static final areaUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'm2', quantityId: 'area_A', name: 'Metrekare', nameEn: 'Square Meter', symbol: 'm²', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'cm2', quantityId: 'area_A', name: 'Santimetrekare', nameEn: 'Square Centimeter', symbol: 'cm²', factorToSi: 1e-4),
    PhysicsUnit.linear(id: 'mm2', quantityId: 'area_A', name: 'Milimetrekare', nameEn: 'Square Millimeter', symbol: 'mm²', factorToSi: 1e-6),
    PhysicsUnit.linear(id: 'km2', quantityId: 'area_A', name: 'Kilometrekare', nameEn: 'Square Kilometer', symbol: 'km²', factorToSi: 1e6),
    PhysicsUnit.linear(id: 'ha', quantityId: 'area_A', name: 'Hektar', nameEn: 'Hectare', symbol: 'ha', factorToSi: 10000.0),
  ];

  // --- HACİM (volume_V) ---
  static final volumeUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'm3', quantityId: 'volume_V', name: 'Metreküp', nameEn: 'Cubic Meter', symbol: 'm³', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'L', quantityId: 'volume_V', name: 'Litre', nameEn: 'Liter', symbol: 'L', factorToSi: 0.001),
    PhysicsUnit.linear(id: 'mL', quantityId: 'volume_V', name: 'Mililitre', nameEn: 'Milliliter', symbol: 'mL', factorToSi: 1e-6),
    PhysicsUnit.linear(id: 'cm3', quantityId: 'volume_V', name: 'Santimetreküp (cc)', nameEn: 'Cubic Centimeter (cc)', symbol: 'cm³', factorToSi: 1e-6),
  ];

  // --- ÖZKÜTLE (density_rho) ---
  static final densityUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'kg_m3', quantityId: 'density_rho', name: 'kg/m³', nameEn: 'kg/m³', symbol: 'kg/m³', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'g_cm3', quantityId: 'density_rho', name: 'g/cm³', nameEn: 'g/cm³', symbol: 'g/cm³', factorToSi: 1000.0),
    PhysicsUnit.linear(id: 'g_mL', quantityId: 'density_rho', name: 'g/mL', nameEn: 'g/mL', symbol: 'g/mL', factorToSi: 1000.0),
  ];

  // --- ELEKTRİK AKIMI (current_I) ---
  static final currentUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'ampere', quantityId: 'current_I', name: 'Amper', nameEn: 'Ampere', symbol: 'A', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'mA', quantityId: 'current_I', name: 'Miliamper', nameEn: 'Milliampere', symbol: 'mA', factorToSi: 0.001),
    PhysicsUnit.linear(id: 'uA', quantityId: 'current_I', name: 'Mikroamper', nameEn: 'Microampere', symbol: 'µA', factorToSi: 1e-6),
    PhysicsUnit.linear(id: 'kA', quantityId: 'current_I', name: 'Kiloamper', nameEn: 'Kiloampere', symbol: 'kA', factorToSi: 1000.0),
  ];

  // --- GERİLİM (voltage_V) ---
  static final voltageUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'volt', quantityId: 'voltage_V', name: 'Volt', nameEn: 'Volt', symbol: 'V', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'mV', quantityId: 'voltage_V', name: 'Milivolt', nameEn: 'Millivolt', symbol: 'mV', factorToSi: 0.001),
    PhysicsUnit.linear(id: 'kV', quantityId: 'voltage_V', name: 'Kilovolt', nameEn: 'Kilovolt', symbol: 'kV', factorToSi: 1000.0),
  ];

  // --- DİRENÇ (resistance_R) ---
  static final resistanceUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'ohm', quantityId: 'resistance_R', name: 'Ohm', nameEn: 'Ohm', symbol: 'Ω', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'k_ohm', quantityId: 'resistance_R', name: 'Kiloohm', nameEn: 'Kiloohm', symbol: 'kΩ', factorToSi: 1000.0),
    PhysicsUnit.linear(id: 'M_ohm', quantityId: 'resistance_R', name: 'Megaohm', nameEn: 'Megaohm', symbol: 'MΩ', factorToSi: 1e6),
    PhysicsUnit.linear(id: 'm_ohm', quantityId: 'resistance_R', name: 'Miliohm', nameEn: 'Milliohm', symbol: 'mΩ', factorToSi: 0.001),
  ];

  // --- ELEKTRİKSEL YÜK (charge_q) ---
  static List<PhysicsUnit> _createChargeUnits(String qId) => [
    PhysicsUnit.linear(id: 'coulomb', quantityId: qId, name: 'Coulomb', nameEn: 'Coulomb', symbol: 'C', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'mC', quantityId: qId, name: 'Milicoulomb', nameEn: 'Millicoulomb', symbol: 'mC', factorToSi: 0.001),
    PhysicsUnit.linear(id: 'uC', quantityId: qId, name: 'Mikrocoulomb', nameEn: 'Microcoulomb', symbol: 'µC', factorToSi: 1e-6),
    PhysicsUnit.linear(id: 'mAh', quantityId: qId, name: 'Miliamper-saat', nameEn: 'Milliampere-hour', symbol: 'mAh', factorToSi: 3.6),
    PhysicsUnit.linear(id: 'Ah', quantityId: qId, name: 'Amper-saat', nameEn: 'Ampere-hour', symbol: 'Ah', factorToSi: 3600.0),
  ];

  static final chargeUnits = _createChargeUnits('charge_q');
  static final secondChargeUnits = _createChargeUnits('secondCharge_Q2');

  // --- İLK HIZ (initialVelocity_v0) ---
  static final initialVelocityUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'm_s', quantityId: 'initialVelocity_v0', name: 'Metre / Saniye', nameEn: 'Meter / Second', symbol: 'm/s', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'km_h', quantityId: 'initialVelocity_v0', name: 'Kilometre / Saat', nameEn: 'Kilometer / Hour', symbol: 'km/h', factorToSi: 1.0 / 3.6),
    PhysicsUnit.linear(id: 'mph', quantityId: 'initialVelocity_v0', name: 'Mil / Saat', nameEn: 'Miles / Hour', symbol: 'mph', factorToSi: 0.44704),
    PhysicsUnit.linear(id: 'ft_s', quantityId: 'initialVelocity_v0', name: 'Fit / Saniye', nameEn: 'Foot / Second', symbol: 'ft/s', factorToSi: 0.3048),
  ];

  // --- YARIÇAP (radius_r) ---
  static final radiusUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'm', quantityId: 'radius_r', name: 'Metre', nameEn: 'Meter', symbol: 'm', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'km', quantityId: 'radius_r', name: 'Kilometre', nameEn: 'Kilometer', symbol: 'km', factorToSi: 1000.0),
    PhysicsUnit.linear(id: 'cm', quantityId: 'radius_r', name: 'Santimetre', nameEn: 'Centimeter', symbol: 'cm', factorToSi: 0.01),
    PhysicsUnit.linear(id: 'mm', quantityId: 'radius_r', name: 'Milimetre', nameEn: 'Millimeter', symbol: 'mm', factorToSi: 0.001),
  ];

  // --- YAY SABİTİ (springConstant_k) ---
  static final springConstantUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'N_m', quantityId: 'springConstant_k', name: 'Newton / Metre', nameEn: 'Newton / Meter', symbol: 'N/m', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'N_cm', quantityId: 'springConstant_k', name: 'Newton / Santimetre', nameEn: 'Newton / Centimeter', symbol: 'N/cm', factorToSi: 100.0),
    PhysicsUnit.linear(id: 'N_mm', quantityId: 'springConstant_k', name: 'Newton / Milimetre', nameEn: 'Newton / Millimeter', symbol: 'N/mm', factorToSi: 1000.0),
    PhysicsUnit.linear(id: 'kN_m', quantityId: 'springConstant_k', name: 'Kilonewton / Metre', nameEn: 'Kilonewton / Meter', symbol: 'kN/m', factorToSi: 1000.0),
  ];

  // --- YAY UZAMASI (springExtension_x) ---
  static final springExtensionUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'm', quantityId: 'springExtension_x', name: 'Metre', nameEn: 'Meter', symbol: 'm', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'cm', quantityId: 'springExtension_x', name: 'Santimetre', nameEn: 'Centimeter', symbol: 'cm', factorToSi: 0.01),
    PhysicsUnit.linear(id: 'mm', quantityId: 'springExtension_x', name: 'Milimetre', nameEn: 'Millimeter', symbol: 'mm', factorToSi: 0.001),
  ];

  // --- BİRİMSİZ KATSAYILAR (frictionCoefficient_mu, refractiveIndex_n, efficiency_eta) ---
  static List<PhysicsUnit> _createUnitlessUnits(String qId) => [
    PhysicsUnit.linear(id: 'unitless', quantityId: qId, name: 'Birimsiz', nameEn: 'Unitless', symbol: '1', factorToSi: 1.0, isSi: true),
  ];

  static final frictionCoefficientUnits = _createUnitlessUnits('frictionCoefficient_mu');
  static final refractiveIndexUnits = _createUnitlessUnits('refractiveIndex_n');

  // --- VERİM (efficiency_eta) ---
  static final efficiencyUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'unitless', quantityId: 'efficiency_eta', name: 'Birimsiz (0-1)', nameEn: 'Unitless (0-1)', symbol: '1', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'percent', quantityId: 'efficiency_eta', name: 'Yüzde', nameEn: 'Percent', symbol: '%', factorToSi: 0.01),
  ];

  // --- NORMAL & SÜRTÜNME KUVVETİ (normalForce_N, frictionForce_Ff) ---
  static List<PhysicsUnit> _createForceUnitsFor(String qId) => [
    PhysicsUnit.linear(id: 'newton', quantityId: qId, name: 'Newton', nameEn: 'Newton', symbol: 'N', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'kN', quantityId: qId, name: 'Kilonewton', nameEn: 'Kilonewton', symbol: 'kN', factorToSi: 1000.0),
    PhysicsUnit.linear(id: 'dyne', quantityId: qId, name: 'Din', nameEn: 'Dyne', symbol: 'dyn', factorToSi: 1e-5),
    PhysicsUnit.linear(id: 'lbf', quantityId: qId, name: 'Pound-Kuvvet', nameEn: 'Pound-Force', symbol: 'lbf', factorToSi: 4.448222),
    PhysicsUnit.linear(id: 'kgf', quantityId: qId, name: 'Kilogram-Kuvvet', nameEn: 'Kilogram-Force', symbol: 'kgf', factorToSi: 9.80665),
  ];

  static final normalForceUnits = _createForceUnitsFor('normalForce_N');
  static final frictionForceUnits = _createForceUnitsFor('frictionForce_Ff');

  // --- İKİNCİ KÜTLE (secondMass_M) ---
  static final secondMassUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'kg', quantityId: 'secondMass_M', name: 'Kilogram', nameEn: 'Kilogram', symbol: 'kg', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'g', quantityId: 'secondMass_M', name: 'Gram', nameEn: 'Gram', symbol: 'g', factorToSi: 0.001),
    PhysicsUnit.linear(id: 'tonne', quantityId: 'secondMass_M', name: 'Ton (Metrik)', nameEn: 'Metric Ton', symbol: 't', factorToSi: 1000.0),
    PhysicsUnit.linear(id: 'lb', quantityId: 'secondMass_M', name: 'Pound (Libre)', nameEn: 'Pound', symbol: 'lb', factorToSi: 0.45359237),
  ];

  // --- ELEKTRİK ENERJİSİ (electricEnergy_E) ---
  static final electricEnergyUnits = _createEnergyUnits('electricEnergy_E');

  // --- SIĞA / KAPASİTANS (capacitance_C) ---
  static final capacitanceUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'farad', quantityId: 'capacitance_C', name: 'Farad', nameEn: 'Farad', symbol: 'F', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'mF', quantityId: 'capacitance_C', name: 'Milifarad', nameEn: 'Millifarad', symbol: 'mF', factorToSi: 1e-3),
    PhysicsUnit.linear(id: 'uF', quantityId: 'capacitance_C', name: 'Mikrofarad', nameEn: 'Microfarad', symbol: 'µF', factorToSi: 1e-6),
    PhysicsUnit.linear(id: 'nF', quantityId: 'capacitance_C', name: 'Nanofarad', nameEn: 'Nanofarad', symbol: 'nF', factorToSi: 1e-9),
    PhysicsUnit.linear(id: 'pF', quantityId: 'capacitance_C', name: 'Pikofarad', nameEn: 'Picofarad', symbol: 'pF', factorToSi: 1e-12),
  ];

  // --- ELEKTRİK ALAN (electricField_E) ---
  static final electricFieldUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'N_C', quantityId: 'electricField_E', name: 'Newton / Coulomb', nameEn: 'Newton / Coulomb', symbol: 'N/C', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'V_m', quantityId: 'electricField_E', name: 'Volt / Metre', nameEn: 'Volt / Meter', symbol: 'V/m', factorToSi: 1.0),
    PhysicsUnit.linear(id: 'kV_m', quantityId: 'electricField_E', name: 'Kilovolt / Metre', nameEn: 'Kilovolt / Meter', symbol: 'kV/m', factorToSi: 1000.0),
    PhysicsUnit.linear(id: 'kN_C', quantityId: 'electricField_E', name: 'Kilonewton / Coulomb', nameEn: 'Kilonewton / Coulomb', symbol: 'kN/C', factorToSi: 1000.0),
  ];

  // --- MANYETİK ALAN (magneticField_B) ---
  static final magneticFieldUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'tesla', quantityId: 'magneticField_B', name: 'Tesla', nameEn: 'Tesla', symbol: 'T', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'mT', quantityId: 'magneticField_B', name: 'Militesla', nameEn: 'Millitesla', symbol: 'mT', factorToSi: 1e-3),
    PhysicsUnit.linear(id: 'uT', quantityId: 'magneticField_B', name: 'Mikrotesla', nameEn: 'Microtesla', symbol: 'µT', factorToSi: 1e-6),
    PhysicsUnit.linear(id: 'gauss', quantityId: 'magneticField_B', name: 'Gauss', nameEn: 'Gauss', symbol: 'G', factorToSi: 1e-4),
  ];

  // --- ÖZDİRENÇ (resistivity_rho_e) ---
  static final resistivityUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'ohm_m', quantityId: 'resistivity_rho_e', name: 'Ohm · Metre', nameEn: 'Ohm · Meter', symbol: 'Ω·m', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'ohm_mm2_m', quantityId: 'resistivity_rho_e', name: 'Ohm · mm²/m', nameEn: 'Ohm · mm²/m', symbol: 'Ω·mm²/m', factorToSi: 1e-6),
    PhysicsUnit.linear(id: 'uohm_m', quantityId: 'resistivity_rho_e', name: 'Mikroohm · Metre', nameEn: 'Microohm · Meter', symbol: 'µΩ·m', factorToSi: 1e-6),
    PhysicsUnit.linear(id: 'nohm_m', quantityId: 'resistivity_rho_e', name: 'Nanoohm · Metre', nameEn: 'Nanoohm · Meter', symbol: 'nΩ·m', factorToSi: 1e-9),
  ];

  // --- SICAKLIK (temperature_T) ---
  static final temperatureUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'kelvin', quantityId: 'temperature_T', name: 'Kelvin', nameEn: 'Kelvin', symbol: 'K', factorToSi: 1.0, isSi: true),
    PhysicsUnit.offset(id: 'celsius', quantityId: 'temperature_T', name: 'Santigrat', nameEn: 'Celsius', symbol: '°C', factorToSi: 1.0, offsetToSi: 273.15),
    PhysicsUnit.offset(id: 'fahrenheit', quantityId: 'temperature_T', name: 'Fahrenhayt', nameEn: 'Fahrenheit', symbol: '°F', factorToSi: 5.0 / 9.0, offsetToSi: 255.3722222222222),
  ];

  // --- SICAKLIK DEĞİŞİMİ (tempChange_dT) ---
  static final tempChangeUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'kelvin', quantityId: 'tempChange_dT', name: 'Kelvin', nameEn: 'Kelvin', symbol: 'K', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'celsius_delta', quantityId: 'tempChange_dT', name: 'Santigrat Farkı', nameEn: 'Celsius Difference', symbol: 'Δ°C', factorToSi: 1.0),
    PhysicsUnit.linear(id: 'fahrenheit_delta', quantityId: 'tempChange_dT', name: 'Fahrenhayt Farkı', nameEn: 'Fahrenheit Difference', symbol: 'Δ°F', factorToSi: 5.0 / 9.0),
  ];

  // --- ISI (heat_Q) ---
  static final heatUnits = _createEnergyUnits('heat_Q');

  // --- ÖZGÜL ISI (specificHeat_c) ---
  static final specificHeatUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'J_kgK', quantityId: 'specificHeat_c', name: 'Joule / (kg·K)', nameEn: 'Joule / (kg·K)', symbol: 'J/(kg·K)', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'kJ_kgK', quantityId: 'specificHeat_c', name: 'Kilojoule / (kg·K)', nameEn: 'Kilojoule / (kg·K)', symbol: 'kJ/(kg·K)', factorToSi: 1000.0),
    PhysicsUnit.linear(id: 'J_gK', quantityId: 'specificHeat_c', name: 'Joule / (g·K)', nameEn: 'Joule / (g·K)', symbol: 'J/(g·K)', factorToSi: 1000.0),
    PhysicsUnit.linear(id: 'cal_gC', quantityId: 'specificHeat_c', name: 'Kalori / (g·°C)', nameEn: 'Calorie / (g·°C)', symbol: 'cal/(g·°C)', factorToSi: 4184.0),
    PhysicsUnit.linear(id: 'kcal_kgC', quantityId: 'specificHeat_c', name: 'Kilokalori / (kg·°C)', nameEn: 'Kilocalorie / (kg·°C)', symbol: 'kcal/(kg·°C)', factorToSi: 4184.0),
  ];

  // --- GİZLİ ISI (latentHeat_L) ---
  static final latentHeatUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'J_kg', quantityId: 'latentHeat_L', name: 'Joule / kg', nameEn: 'Joule / kg', symbol: 'J/kg', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'kJ_kg', quantityId: 'latentHeat_L', name: 'Kilojoule / kg', nameEn: 'Kilojoule / kg', symbol: 'kJ/kg', factorToSi: 1000.0),
    PhysicsUnit.linear(id: 'MJ_kg', quantityId: 'latentHeat_L', name: 'Megajoule / kg', nameEn: 'Megajoule / kg', symbol: 'MJ/kg', factorToSi: 1e6),
    PhysicsUnit.linear(id: 'cal_g', quantityId: 'latentHeat_L', name: 'Kalori / g', nameEn: 'Calorie / g', symbol: 'cal/g', factorToSi: 4184.0),
  ];

  // --- MOL (moles_n) ---
  static final molesUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'mol', quantityId: 'moles_n', name: 'Mol', nameEn: 'Mole', symbol: 'mol', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'kmol', quantityId: 'moles_n', name: 'Kilomol', nameEn: 'Kilomole', symbol: 'kmol', factorToSi: 1000.0),
    PhysicsUnit.linear(id: 'mmol', quantityId: 'moles_n', name: 'Milimol', nameEn: 'Millimole', symbol: 'mmol', factorToSi: 0.001),
  ];

  // --- FREKANS (frequency_f) ---
  static final frequencyUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'hertz', quantityId: 'frequency_f', name: 'Hertz', nameEn: 'Hertz', symbol: 'Hz', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'kHz', quantityId: 'frequency_f', name: 'Kilohertz', nameEn: 'Kilohertz', symbol: 'kHz', factorToSi: 1000.0),
    PhysicsUnit.linear(id: 'MHz', quantityId: 'frequency_f', name: 'Megahertz', nameEn: 'Megahertz', symbol: 'MHz', factorToSi: 1e6),
    PhysicsUnit.linear(id: 'GHz', quantityId: 'frequency_f', name: 'Gigahertz', nameEn: 'Gigahertz', symbol: 'GHz', factorToSi: 1e9),
    PhysicsUnit.linear(id: 'rpm', quantityId: 'frequency_f', name: 'Devir / Dakika', nameEn: 'Revolutions / Minute', symbol: 'rpm', factorToSi: 1.0 / 60.0),
  ];

  // --- PERİYOT (period_T) ---
  static final periodUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 's', quantityId: 'period_T', name: 'Saniye', nameEn: 'Second', symbol: 's', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'ms', quantityId: 'period_T', name: 'Milisaniye', nameEn: 'Millisecond', symbol: 'ms', factorToSi: 0.001),
    PhysicsUnit.linear(id: 'us', quantityId: 'period_T', name: 'Mikrosaniye', nameEn: 'Microsecond', symbol: 'µs', factorToSi: 1e-6),
    PhysicsUnit.linear(id: 'min', quantityId: 'period_T', name: 'Dakika', nameEn: 'Minute', symbol: 'min', factorToSi: 60.0),
    PhysicsUnit.linear(id: 'h', quantityId: 'period_T', name: 'Saat', nameEn: 'Hour', symbol: 'h', factorToSi: 3600.0),
  ];

  // --- DALGA BOYU (wavelength_lambda) ---
  static final wavelengthUnits = <PhysicsUnit>[
    PhysicsUnit.linear(id: 'm', quantityId: 'wavelength_lambda', name: 'Metre', nameEn: 'Meter', symbol: 'm', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'km', quantityId: 'wavelength_lambda', name: 'Kilometre', nameEn: 'Kilometer', symbol: 'km', factorToSi: 1000.0),
    PhysicsUnit.linear(id: 'cm', quantityId: 'wavelength_lambda', name: 'Santimetre', nameEn: 'Centimeter', symbol: 'cm', factorToSi: 0.01),
    PhysicsUnit.linear(id: 'mm', quantityId: 'wavelength_lambda', name: 'Milimetre', nameEn: 'Millimeter', symbol: 'mm', factorToSi: 0.001),
    PhysicsUnit.linear(id: 'um', quantityId: 'wavelength_lambda', name: 'Mikrometre', nameEn: 'Micrometer', symbol: 'µm', factorToSi: 1e-6),
    PhysicsUnit.linear(id: 'nm', quantityId: 'wavelength_lambda', name: 'Nanometre', nameEn: 'Nanometer', symbol: 'nm', factorToSi: 1e-9),
  ];

  // --- MERCEK UZAKLIKLARI (focalLength_f, objectDistance_do, imageDistance_di) ---
  static List<PhysicsUnit> _createOpticsDistanceUnits(String qId) => [
    PhysicsUnit.linear(id: 'm', quantityId: qId, name: 'Metre', nameEn: 'Meter', symbol: 'm', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'cm', quantityId: qId, name: 'Santimetre', nameEn: 'Centimeter', symbol: 'cm', factorToSi: 0.01),
    PhysicsUnit.linear(id: 'mm', quantityId: qId, name: 'Milimetre', nameEn: 'Millimeter', symbol: 'mm', factorToSi: 0.001),
    PhysicsUnit.linear(id: 'km', quantityId: qId, name: 'Kilometre', nameEn: 'Kilometer', symbol: 'km', factorToSi: 1000.0),
  ];

  static final focalLengthUnits = _createOpticsDistanceUnits('focalLength_f');
  static final objectDistanceUnits = _createOpticsDistanceUnits('objectDistance_do');
  static final imageDistanceUnits = _createOpticsDistanceUnits('imageDistance_di');

  // --- HIZ TÜREVLERİ (waveSpeed_v, lightSpeed_v) ---
  static List<PhysicsUnit> _createVelocityUnitsFor(String qId) => [
    PhysicsUnit.linear(id: 'm_s', quantityId: qId, name: 'Metre / Saniye', nameEn: 'Meter / Second', symbol: 'm/s', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'km_h', quantityId: qId, name: 'Kilometre / Saat', nameEn: 'Kilometer / Hour', symbol: 'km/h', factorToSi: 1.0 / 3.6),
    PhysicsUnit.linear(id: 'km_s', quantityId: qId, name: 'Kilometre / Saniye', nameEn: 'Kilometer / Second', symbol: 'km/s', factorToSi: 1000.0),
  ];

  static final waveSpeedUnits = _createVelocityUnitsFor('waveSpeed_v');
  static final lightSpeedUnits = _createVelocityUnitsFor('lightSpeed_v');

  // --- UZAKLIK TÜREVLERİ (gravDistance_r, chargeDistance_r, conductorLength_L, plateDistance_d) ---
  static List<PhysicsUnit> _createDistanceUnitsFor(String qId) => [
    PhysicsUnit.linear(id: 'm', quantityId: qId, name: 'Metre', nameEn: 'Meter', symbol: 'm', factorToSi: 1.0, isSi: true),
    PhysicsUnit.linear(id: 'cm', quantityId: qId, name: 'Santimetre', nameEn: 'Centimeter', symbol: 'cm', factorToSi: 0.01),
    PhysicsUnit.linear(id: 'mm', quantityId: qId, name: 'Milimetre', nameEn: 'Millimeter', symbol: 'mm', factorToSi: 0.001),
    PhysicsUnit.linear(id: 'km', quantityId: qId, name: 'Kilometre', nameEn: 'Kilometer', symbol: 'km', factorToSi: 1000.0),
  ];

  static final gravDistanceUnits = _createDistanceUnitsFor('gravDistance_r');
  static final chargeDistanceUnits = _createDistanceUnitsFor('chargeDistance_r');
  static final conductorLengthUnits = _createDistanceUnitsFor('conductorLength_L');
  static final plateDistanceUnits = _createDistanceUnitsFor('plateDistance_d');

  /// Büyüklük ID'sine göre birimler haritası
  static final Map<String, List<PhysicsUnit>> _unitsByQuantityId = {
    'distance_d': distanceUnits,
    'time_t': timeUnits,
    'velocity_v': velocityUnits,
    'accel_a': accelerationUnits,
    'gravity_g': gravityUnits,
    'mass_m': massUnits,
    'force_F': forceUnits,
    'weight_W': weightUnits,
    'work_W': workUnits,
    'energy_Ek': kineticEnergyUnits,
    'energy_Ep': potentialEnergyUnits,
    'power_P': powerUnits,
    'instantaneousPower_Pinst': instantaneousPowerUnits,
    'pressure_P': pressureUnits,
    'momentum_p': momentumUnits,
    'impulse_I': impulseUnits,
    'area_A': areaUnits,
    'volume_V': volumeUnits,
    'density_rho': densityUnits,
    'current_I': currentUnits,
    'voltage_V': voltageUnits,
    'resistance_R': resistanceUnits,
    'charge_q': chargeUnits,
    'initialVelocity_v0': initialVelocityUnits,
    'radius_r': radiusUnits,
    'springConstant_k': springConstantUnits,
    'springExtension_x': springExtensionUnits,
    'frictionCoefficient_mu': frictionCoefficientUnits,
    'normalForce_N': normalForceUnits,
    'frictionForce_Ff': frictionForceUnits,
    'secondMass_M': secondMassUnits,
    'electricEnergy_E': electricEnergyUnits,
    'capacitance_C': capacitanceUnits,
    'electricField_E': electricFieldUnits,
    'magneticField_B': magneticFieldUnits,
    'secondCharge_Q2': secondChargeUnits,
    'resistivity_rho_e': resistivityUnits,
    'temperature_T': temperatureUnits,
    'tempChange_dT': tempChangeUnits,
    'heat_Q': heatUnits,
    'specificHeat_c': specificHeatUnits,
    'latentHeat_L': latentHeatUnits,
    'moles_n': molesUnits,
    'efficiency_eta': efficiencyUnits,
    'frequency_f': frequencyUnits,
    'period_T': periodUnits,
    'wavelength_lambda': wavelengthUnits,
    'refractiveIndex_n': refractiveIndexUnits,
    'focalLength_f': focalLengthUnits,
    'objectDistance_do': objectDistanceUnits,
    'imageDistance_di': imageDistanceUnits,
    'waveSpeed_v': waveSpeedUnits,
    'lightSpeed_v': lightSpeedUnits,
    'gravDistance_r': gravDistanceUnits,
    'chargeDistance_r': chargeDistanceUnits,
    'conductorLength_L': conductorLengthUnits,
    'plateDistance_d': plateDistanceUnits,
  };

  /// Belirli bir büyüklüğe ait tüm birimleri getirir
  static List<PhysicsUnit> getUnitsForQuantity(String quantityId) {
    return _unitsByQuantityId[quantityId] ?? [];
  }

  /// Belirli bir büyüklüğün SI birimini getirir
  static PhysicsUnit? getSiUnit(String quantityId) {
    final units = getUnitsForQuantity(quantityId);
    if (units.isEmpty) return null;
    return units.firstWhere((u) => u.isSi, orElse: () => units.first);
  }

  /// Birim ID'sine ve büyüklük ID'sine göre birimi bulur
  static PhysicsUnit? findUnit(String quantityId, String unitId) {
    final units = getUnitsForQuantity(quantityId);
    return units.where((u) => u.id == unitId).firstOrNull;
  }
}
