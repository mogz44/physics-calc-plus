import '../models/physics_category.dart';
import '../models/physics_quantity.dart';

/// Physics Calc+ kütüphanesindeki tüm fiziksel büyüklükler (TR / EN destekli).
class StandardQuantities {
  StandardQuantities._();

  // --- MEKANİK ---
  static const mass = PhysicsQuantity(
    id: 'mass_m',
    name: 'Kütle',
    nameEn: 'Mass',
    symbol: 'm',
    icon: '🧱',
    category: PhysicsCategory.mechanics,
    defaultUnitId: 'kg',
  );

  static const distance = PhysicsQuantity(
    id: 'distance_d',
    name: 'Yol / Konum',
    nameEn: 'Distance / Displacement',
    symbol: 'd',
    icon: '📏',
    category: PhysicsCategory.mechanics,
    defaultUnitId: 'm',
  );

  static const time = PhysicsQuantity(
    id: 'time_t',
    name: 'Zaman',
    nameEn: 'Time',
    symbol: 't',
    icon: '⏱️',
    category: PhysicsCategory.mechanics,
    defaultUnitId: 's',
  );

  static const velocity = PhysicsQuantity(
    id: 'velocity_v',
    name: 'Hız',
    nameEn: 'Velocity',
    symbol: 'v',
    icon: '🏎️',
    category: PhysicsCategory.mechanics,
    defaultUnitId: 'm_s',
  );

  static const acceleration = PhysicsQuantity(
    id: 'accel_a',
    name: 'İvme',
    nameEn: 'Acceleration',
    symbol: 'a',
    icon: '🚀',
    category: PhysicsCategory.mechanics,
    defaultUnitId: 'm_s2',
  );

  static const force = PhysicsQuantity(
    id: 'force_F',
    name: 'Kuvvet',
    nameEn: 'Force',
    symbol: 'F',
    icon: '💥',
    category: PhysicsCategory.mechanics,
    defaultUnitId: 'newton',
  );

  static const weight = PhysicsQuantity(
    id: 'weight_W',
    name: 'Ağırlık',
    nameEn: 'Weight',
    symbol: 'W',
    icon: '⚖️',
    category: PhysicsCategory.mechanics,
    defaultUnitId: 'newton',
  );

  static const work = PhysicsQuantity(
    id: 'work_W',
    name: 'İş',
    nameEn: 'Work',
    symbol: 'W',
    icon: '💼',
    category: PhysicsCategory.mechanics,
    defaultUnitId: 'joule',
  );

  static const kineticEnergy = PhysicsQuantity(
    id: 'energy_Ek',
    name: 'Kinetik Enerji',
    nameEn: 'Kinetic Energy',
    symbol: 'E_k',
    icon: '⚡',
    category: PhysicsCategory.mechanics,
    defaultUnitId: 'joule',
  );

  static const potentialEnergy = PhysicsQuantity(
    id: 'energy_Ep',
    name: 'Potansiyel Enerji',
    nameEn: 'Potential Energy',
    symbol: 'E_p',
    icon: '🏔️',
    category: PhysicsCategory.mechanics,
    defaultUnitId: 'joule',
  );

  static const power = PhysicsQuantity(
    id: 'power_P',
    name: 'Mekanik Güç',
    nameEn: 'Mechanical Power',
    symbol: 'P',
    icon: '⚡',
    category: PhysicsCategory.mechanics,
    defaultUnitId: 'watt',
  );

  static const instantaneousPower = PhysicsQuantity(
    id: 'instantaneousPower_Pinst',
    name: 'Anlık Güç',
    nameEn: 'Instantaneous Power',
    symbol: 'P_ins',
    icon: '⚡',
    category: PhysicsCategory.mechanics,
    defaultUnitId: 'watt',
  );

  static const pressure = PhysicsQuantity(
    id: 'pressure_P',
    name: 'Basınç',
    nameEn: 'Pressure',
    symbol: 'P',
    icon: '🎈',
    category: PhysicsCategory.mechanics,
    defaultUnitId: 'pascal',
  );

  static const momentum = PhysicsQuantity(
    id: 'momentum_p',
    name: 'Momentum',
    nameEn: 'Linear Momentum',
    symbol: 'p',
    icon: '🎳',
    category: PhysicsCategory.mechanics,
    defaultUnitId: 'kg_m_s',
  );

  static const impulse = PhysicsQuantity(
    id: 'impulse_I',
    name: 'İtiş (İmpuls)',
    nameEn: 'Impulse',
    symbol: 'I',
    icon: '💥',
    category: PhysicsCategory.mechanics,
    defaultUnitId: 'N_s_impulse',
  );

  static const area = PhysicsQuantity(
    id: 'area_A',
    name: 'Alan',
    nameEn: 'Area',
    symbol: 'A',
    icon: '📐',
    category: PhysicsCategory.mechanics,
    defaultUnitId: 'm2',
  );

  static const volume = PhysicsQuantity(
    id: 'volume_V',
    name: 'Hacim',
    nameEn: 'Volume',
    symbol: 'V',
    icon: '📦',
    category: PhysicsCategory.mechanics,
    defaultUnitId: 'm3',
  );

  static const density = PhysicsQuantity(
    id: 'density_rho',
    name: 'Özkütle / Yoğunluk',
    nameEn: 'Density',
    symbol: 'ρ',
    icon: '🧊',
    category: PhysicsCategory.mechanics,
    defaultUnitId: 'kg_m3',
  );

  static const gravity = PhysicsQuantity(
    id: 'gravity_g',
    name: 'Yerçekimi İvmesi',
    nameEn: 'Gravitational Acceleration',
    symbol: 'g',
    icon: '🌍',
    category: PhysicsCategory.mechanics,
    defaultUnitId: 'm_s2',
  );

  static const initialVelocity = PhysicsQuantity(
    id: 'initialVelocity_v0',
    name: 'İlk Hız',
    nameEn: 'Initial Velocity',
    symbol: 'v₀',
    icon: '🎬',
    category: PhysicsCategory.mechanics,
    defaultUnitId: 'm_s',
  );

  static const radius = PhysicsQuantity(
    id: 'radius_r',
    name: 'Yarıçap',
    nameEn: 'Radius',
    symbol: 'r',
    icon: '⭕',
    category: PhysicsCategory.mechanics,
    defaultUnitId: 'm',
  );

  static const springConstant = PhysicsQuantity(
    id: 'springConstant_k',
    name: 'Yay Sabiti',
    nameEn: 'Spring Constant',
    symbol: 'k',
    icon: '🌀',
    category: PhysicsCategory.mechanics,
    defaultUnitId: 'N_m',
  );

  static const springExtension = PhysicsQuantity(
    id: 'springExtension_x',
    name: 'Yay Uzaması / Sıkışması',
    nameEn: 'Spring Extension / Compression',
    symbol: 'x',
    icon: '📏',
    category: PhysicsCategory.mechanics,
    defaultUnitId: 'm',
  );

  static const frictionCoefficient = PhysicsQuantity(
    id: 'frictionCoefficient_mu',
    name: 'Sürtünme Katsayısı',
    nameEn: 'Friction Coefficient',
    symbol: 'μ',
    icon: '🛞',
    category: PhysicsCategory.mechanics,
    defaultUnitId: 'unitless',
  );

  static const normalForce = PhysicsQuantity(
    id: 'normalForce_N',
    name: 'Normal Kuvvet',
    nameEn: 'Normal Force',
    symbol: 'N',
    icon: '⬆️',
    category: PhysicsCategory.mechanics,
    defaultUnitId: 'newton',
  );

  static const frictionForce = PhysicsQuantity(
    id: 'frictionForce_Ff',
    name: 'Sürtünme Kuvveti',
    nameEn: 'Friction Force',
    symbol: 'F_f',
    icon: '🧱',
    category: PhysicsCategory.mechanics,
    defaultUnitId: 'newton',
  );

  static const secondMass = PhysicsQuantity(
    id: 'secondMass_M',
    name: 'İkinci Kütle',
    nameEn: 'Second Mass',
    symbol: 'M',
    icon: '🪨',
    category: PhysicsCategory.mechanics,
    defaultUnitId: 'kg',
  );

  static const gravDistance = PhysicsQuantity(
    id: 'gravDistance_r',
    name: 'Kütleler Arası Uzaklık',
    nameEn: 'Distance Between Masses',
    symbol: 'r',
    icon: '🪐',
    category: PhysicsCategory.mechanics,
    defaultUnitId: 'm',
  );

  // --- ELEKTRİK & MANYETİZMA ---
  static const current = PhysicsQuantity(
    id: 'current_I',
    name: 'Elektrik Akımı',
    nameEn: 'Electric Current',
    symbol: 'I',
    icon: '🔌',
    category: PhysicsCategory.electricity,
    defaultUnitId: 'ampere',
  );

  static const voltage = PhysicsQuantity(
    id: 'voltage_V',
    name: 'Gerilim (Voltaj)',
    nameEn: 'Voltage',
    symbol: 'V',
    icon: '🔋',
    category: PhysicsCategory.electricity,
    defaultUnitId: 'volt',
  );

  static const resistance = PhysicsQuantity(
    id: 'resistance_R',
    name: 'Elektriksel Direnç',
    nameEn: 'Resistance',
    symbol: 'R',
    icon: '💡',
    category: PhysicsCategory.electricity,
    defaultUnitId: 'ohm',
  );

  static const charge = PhysicsQuantity(
    id: 'charge_q',
    name: 'Elektriksel Yük',
    nameEn: 'Electric Charge',
    symbol: 'q',
    icon: '⚡',
    category: PhysicsCategory.electricity,
    defaultUnitId: 'coulomb',
  );

  static const electricEnergy = PhysicsQuantity(
    id: 'electricEnergy_E',
    name: 'Elektrik Enerjisi',
    nameEn: 'Electric Energy',
    symbol: 'E',
    icon: '🔆',
    category: PhysicsCategory.electricity,
    defaultUnitId: 'joule',
  );

  static const capacitance = PhysicsQuantity(
    id: 'capacitance_C',
    name: 'Elektriksel Sığa (Kapasitans)',
    nameEn: 'Capacitance',
    symbol: 'C',
    icon: '🔲',
    category: PhysicsCategory.electricity,
    defaultUnitId: 'farad',
  );

  static const electricField = PhysicsQuantity(
    id: 'electricField_E',
    name: 'Elektrik Alan',
    nameEn: 'Electric Field',
    symbol: 'E',
    icon: '🌐',
    category: PhysicsCategory.electricity,
    defaultUnitId: 'N_C',
  );

  static const magneticField = PhysicsQuantity(
    id: 'magneticField_B',
    name: 'Manyetik Alan',
    nameEn: 'Magnetic Field',
    symbol: 'B',
    icon: '🧲',
    category: PhysicsCategory.electricity,
    defaultUnitId: 'tesla',
  );

  static const secondCharge = PhysicsQuantity(
    id: 'secondCharge_Q2',
    name: 'İkinci Yük',
    nameEn: 'Second Charge',
    symbol: 'Q',
    icon: '⚛️',
    category: PhysicsCategory.electricity,
    defaultUnitId: 'coulomb',
  );

  static const resistivity = PhysicsQuantity(
    id: 'resistivity_rho_e',
    name: 'Özdirenç',
    nameEn: 'Resistivity',
    symbol: 'ρ',
    icon: '🧵',
    category: PhysicsCategory.electricity,
    defaultUnitId: 'ohm_m',
  );

  static const chargeDistance = PhysicsQuantity(
    id: 'chargeDistance_r',
    name: 'Yükler Arası Uzaklık',
    nameEn: 'Distance Between Charges',
    symbol: 'r',
    icon: '⚛️',
    category: PhysicsCategory.electricity,
    defaultUnitId: 'm',
  );

  static const conductorLength = PhysicsQuantity(
    id: 'conductorLength_L',
    name: 'İletken Uzunluğu',
    nameEn: 'Conductor Length',
    symbol: 'L',
    icon: '〰️',
    category: PhysicsCategory.electricity,
    defaultUnitId: 'm',
  );

  static const plateDistance = PhysicsQuantity(
    id: 'plateDistance_d',
    name: 'Plakalar Arası Uzaklık',
    nameEn: 'Distance Between Plates',
    symbol: 'd',
    icon: '🔋',
    category: PhysicsCategory.electricity,
    defaultUnitId: 'm',
  );

  // --- TERMODİNAMİK ---
  static const temperature = PhysicsQuantity(
    id: 'temperature_T',
    name: 'Sıcaklık',
    nameEn: 'Temperature',
    symbol: 'T',
    icon: '🌡️',
    category: PhysicsCategory.thermodynamics,
    defaultUnitId: 'kelvin',
  );

  static const tempChange = PhysicsQuantity(
    id: 'tempChange_dT',
    name: 'Sıcaklık Değişimi',
    nameEn: 'Temperature Change',
    symbol: 'ΔT',
    icon: '📈',
    category: PhysicsCategory.thermodynamics,
    defaultUnitId: 'kelvin',
  );

  static const heat = PhysicsQuantity(
    id: 'heat_Q',
    name: 'Isı',
    nameEn: 'Heat',
    symbol: 'Q',
    icon: '🔥',
    category: PhysicsCategory.thermodynamics,
    defaultUnitId: 'joule',
  );

  static const specificHeat = PhysicsQuantity(
    id: 'specificHeat_c',
    name: 'Özgül Isı Kapasitesi',
    nameEn: 'Specific Heat Capacity',
    symbol: 'c',
    icon: '🍲',
    category: PhysicsCategory.thermodynamics,
    defaultUnitId: 'J_kgK',
  );

  static const latentHeat = PhysicsQuantity(
    id: 'latentHeat_L',
    name: 'Gizli Isı (Özgül)',
    nameEn: 'Specific Latent Heat',
    symbol: 'L',
    icon: '💧',
    category: PhysicsCategory.thermodynamics,
    defaultUnitId: 'J_kg',
  );

  static const moles = PhysicsQuantity(
    id: 'moles_n',
    name: 'Madde Miktarı (Mol)',
    nameEn: 'Amount of Substance',
    symbol: 'n',
    icon: '⚗️',
    category: PhysicsCategory.thermodynamics,
    defaultUnitId: 'mol',
  );

  static const efficiency = PhysicsQuantity(
    id: 'efficiency_eta',
    name: 'Verim',
    nameEn: 'Efficiency',
    symbol: 'η',
    icon: '📊',
    category: PhysicsCategory.thermodynamics,
    defaultUnitId: 'unitless',
  );

  // --- DALGA & OPTİK ---
  static const frequency = PhysicsQuantity(
    id: 'frequency_f',
    name: 'Frekans',
    nameEn: 'Frequency',
    symbol: 'f',
    icon: '📶',
    category: PhysicsCategory.wavesOptics,
    defaultUnitId: 'hertz',
  );

  static const period = PhysicsQuantity(
    id: 'period_T',
    name: 'Periyot',
    nameEn: 'Period',
    symbol: 'T',
    icon: '🔁',
    category: PhysicsCategory.wavesOptics,
    defaultUnitId: 's',
  );

  static const wavelength = PhysicsQuantity(
    id: 'wavelength_lambda',
    name: 'Dalga Boyu',
    nameEn: 'Wavelength',
    symbol: 'λ',
    icon: '🌊',
    category: PhysicsCategory.wavesOptics,
    defaultUnitId: 'm',
  );

  static const refractiveIndex = PhysicsQuantity(
    id: 'refractiveIndex_n',
    name: 'Kırılma İndisi',
    nameEn: 'Refractive Index',
    symbol: 'n',
    icon: '🔍',
    category: PhysicsCategory.wavesOptics,
    defaultUnitId: 'unitless',
  );

  static const focalLength = PhysicsQuantity(
    id: 'focalLength_f',
    name: 'Odak Uzaklığı',
    nameEn: 'Focal Length',
    symbol: 'f',
    icon: '🎯',
    category: PhysicsCategory.wavesOptics,
    defaultUnitId: 'm',
  );

  static const objectDistance = PhysicsQuantity(
    id: 'objectDistance_do',
    name: 'Cisim Uzaklığı',
    nameEn: 'Object Distance',
    symbol: 'd_o',
    icon: '🕯️',
    category: PhysicsCategory.wavesOptics,
    defaultUnitId: 'm',
  );

  static const imageDistance = PhysicsQuantity(
    id: 'imageDistance_di',
    name: 'Görüntü Uzaklığı',
    nameEn: 'Image Distance',
    symbol: 'd_i',
    icon: '🖼️',
    category: PhysicsCategory.wavesOptics,
    defaultUnitId: 'm',
  );

  static const waveSpeed = PhysicsQuantity(
    id: 'waveSpeed_v',
    name: 'Dalga Hızı',
    nameEn: 'Wave Speed',
    symbol: 'v',
    icon: '🌊',
    category: PhysicsCategory.wavesOptics,
    defaultUnitId: 'm_s',
  );

  static const lightSpeed = PhysicsQuantity(
    id: 'lightSpeed_v',
    name: 'Ortamda Işık Hızı',
    nameEn: 'Speed of Light in Medium',
    symbol: 'v',
    icon: '💡',
    category: PhysicsCategory.wavesOptics,
    defaultUnitId: 'm_s',
  );

  /// Tüm kayıtlı büyüklüklerin listesi
  static const List<PhysicsQuantity> all = [
    // Mekanik
    distance,
    time,
    velocity,
    acceleration,
    mass,
    force,
    weight,
    work,
    kineticEnergy,
    potentialEnergy,
    power,
    instantaneousPower,
    pressure,
    momentum,
    impulse,
    area,
    volume,
    density,
    gravity,
    initialVelocity,
    radius,
    springConstant,
    springExtension,
    frictionCoefficient,
    normalForce,
    frictionForce,
    secondMass,
    gravDistance,
    // Elektrik
    current,
    voltage,
    resistance,
    charge,
    electricEnergy,
    capacitance,
    electricField,
    magneticField,
    secondCharge,
    resistivity,
    chargeDistance,
    conductorLength,
    plateDistance,
    // Termodinamik
    temperature,
    tempChange,
    heat,
    specificHeat,
    latentHeat,
    moles,
    efficiency,
    // Dalga & Optik
    frequency,
    period,
    wavelength,
    refractiveIndex,
    focalLength,
    objectDistance,
    imageDistance,
    waveSpeed,
    lightSpeed,
  ];

  static final Map<String, PhysicsQuantity> _byId = {
    for (final q in all) q.id: q,
  };

  static PhysicsQuantity? getById(String id) => _byId[id];
}
