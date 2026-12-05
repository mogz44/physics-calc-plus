import 'dart:math' as math;
import '../models/formula.dart';

/// Physics Calc+ kütüphanesindeki tüm formüller ve açık türevleri.
/// Her formül tek bir hedef büyüklüğü bulur ve sıfıra bölünme kontrollerini içerir.
class StandardFormulas {
  StandardFormulas._();

  static final List<Formula> all = [
    // ==========================================
    // 1. SABİT HIZLI HAREKET (d = v * t)
    // ==========================================
    Formula(
      id: 'kinematics_dist_from_vt',
      groupName: 'Sabit Hızlı Hareket',
      description: 'Mesafe Hesabı',
      groupNameAr: 'الحركة بسرعة ثابتة',
      descriptionAr: 'حساب المسافة',
      latex: 'd = v \\cdot t',
      targetQuantityId: 'distance_d',
      requiredQuantityIds: ['velocity_v', 'time_t'],
      // İvmeli / ilk hızlı hareket söz konusuysa kinematik denklemler devralır.
      // Sıfır girilen ivme / ilk hız sabit hızlı hareketi engellemez; ancak
      // yarıçap verilmişse dairesel hareket söz konusudur, bu kural devre dışı kalır.
      isValid: (v, userIds) =>
          (v['accel_a'] ?? 0) == 0 &&
          (v['initialVelocity_v0'] ?? 0) == 0 &&
          !userIds.contains('radius_r'),
      calculate: (v) => v['velocity_v']! * v['time_t']!,
    ),
    Formula(
      id: 'kinematics_vel_from_dt',
      groupName: 'Sabit Hızlı Hareket',
      description: 'Hız Hesabı',
      groupNameAr: 'الحركة بسرعة ثابتة',
      descriptionAr: 'حساب السرعة',
      latex: 'v = d / t',
      targetQuantityId: 'velocity_v',
      requiredQuantityIds: ['distance_d', 'time_t'],
      isValid: (v, userIds) =>
          v['time_t']! != 0 &&
          (v['accel_a'] ?? 0) == 0 &&
          (v['initialVelocity_v0'] ?? 0) == 0 &&
          !userIds.contains('radius_r'),
      calculate: (v) => v['distance_d']! / v['time_t']!,
    ),
    Formula(
      id: 'kinematics_time_from_dv',
      groupName: 'Sabit Hızlı Hareket',
      description: 'Zaman Hesabı',
      groupNameAr: 'الحركة بسرعة ثابتة',
      descriptionAr: 'حساب الزمن',
      latex: 't = d / v',
      targetQuantityId: 'time_t',
      requiredQuantityIds: ['distance_d', 'velocity_v'],
      isValid: (v, userIds) =>
          v['velocity_v']! != 0 &&
          (v['accel_a'] ?? 0) == 0 &&
          (v['initialVelocity_v0'] ?? 0) == 0 &&
          !userIds.contains('radius_r'),
      calculate: (v) => v['distance_d']! / v['velocity_v']!,
    ),

    // ==========================================
    // 2. SABİT İVMELİ HIZ DEĞİŞİMİ (v = a * t)
    // ==========================================
    Formula(
      id: 'kinematics_vel_from_at',
      groupName: 'Sabit İvmeli Hareket',
      description: 'Hız Hesabı',
      groupNameAr: 'الحركة بتسارع ثابت',
      descriptionAr: 'حساب السرعة',
      latex: 'v = a \\cdot t',
      targetQuantityId: 'velocity_v',
      requiredQuantityIds: ['accel_a', 'time_t'],
      // İlk hız biliniyorsa v = v0 + a·t formülü devralır; yarıçap varsa
      // (dairesel hareket) doğrusal ivme kısayolu kullanılmaz
      // Yol (d) ve zaman biliniyorsa v0 önce d = v0·t + ½at² ile bulunmalıdır;
      // aksi halde v0=0 varsayımı verilen yolla çelişebilir
      isValid: (v, userIds) =>
          (v['initialVelocity_v0'] ?? 0) == 0 &&
          !userIds.contains('radius_r') &&
          !(v.containsKey('distance_d') && v['time_t']! != 0),
      calculate: (v) => v['accel_a']! * v['time_t']!,
    ),
    Formula(
      id: 'kinematics_accel_from_vt',
      groupName: 'Sabit İvmeli Hareket',
      description: 'İvme Hesabı',
      groupNameAr: 'الحركة بتسارع ثابت',
      descriptionAr: 'حساب التسارع',
      latex: 'a = v / t',
      targetQuantityId: 'accel_a',
      requiredQuantityIds: ['velocity_v', 'time_t'],
      // Yol (d) kullanıcı girdiyse v0 önce v0 = 2d/t - v ile bulunmalıdır;
      // aksi halde v0=0 varsayımı verilen yolla çelişebilir
      isValid: (v, userIds) =>
          v['time_t']! != 0 &&
          (v['initialVelocity_v0'] ?? 0) == 0 &&
          !userIds.contains('radius_r') &&
          !userIds.contains('distance_d'),
      calculate: (v) => v['velocity_v']! / v['time_t']!,
    ),
    Formula(
      id: 'kinematics_v0_from_dvt',
      groupName: 'Sabit İvmeli Hareket',
      description: 'İlk Hız Hesabı (Yol, Hız ve Zamandan)',
      groupNameAr: 'الحركة بتسارع ثابت',
      descriptionAr: 'حساب السرعة الابتدائية (من المسافة والسرعة والزمن)',
      latex: 'v_0 = \\frac{2d}{t} - v',
      targetQuantityId: 'initialVelocity_v0',
      requiredQuantityIds: ['distance_d', 'velocity_v', 'time_t'],
      isValid: (v, userIds) =>
          v['time_t']! != 0 && !userIds.contains('radius_r'),
      calculate: (v) =>
          2 * v['distance_d']! / v['time_t']! - v['velocity_v']!,
    ),
    Formula(
      id: 'kinematics_time_from_va',
      groupName: 'Sabit İvmeli Hareket',
      description: 'Zaman Hesabı',
      groupNameAr: 'الحركة بتسارع ثابت',
      descriptionAr: 'حساب الزمن',
      latex: 't = v / a',
      targetQuantityId: 'time_t',
      requiredQuantityIds: ['velocity_v', 'accel_a'],
      // Yol (d) biliniyorsa önce zamansız denklem v0'ı belirlemelidir;
      // aksi halde v0=0 varsayımı verilen yol ile çelişebilir
      isValid: (v, userIds) =>
          v['accel_a']! != 0 &&
          (v['initialVelocity_v0'] ?? 0) == 0 &&
          !userIds.contains('radius_r') &&
          !v.containsKey('distance_d'),
      calculate: (v) => v['velocity_v']! / v['accel_a']!,
    ),

    // ==========================================
    // 3. NEWTON 2. YASASI (F = m * a)
    // ==========================================
    Formula(
      id: 'newton_2nd_force',
      groupName: 'Newton 2. Yasası',
      description: 'Kuvvet Hesabı',
      groupNameAr: 'قانون نيوتن الثاني',
      descriptionAr: 'حساب القوة',
      latex: 'F = m \\cdot a',
      targetQuantityId: 'force_F',
      requiredQuantityIds: ['mass_m', 'accel_a'],
      calculate: (v) => v['mass_m']! * v['accel_a']!,
    ),
    Formula(
      id: 'newton_2nd_mass',
      groupName: 'Newton 2. Yasası',
      description: 'Kütle Hesabı',
      groupNameAr: 'قانون نيوتن الثاني',
      descriptionAr: 'حساب الكتلة',
      latex: 'm = F / a',
      targetQuantityId: 'mass_m',
      requiredQuantityIds: ['force_F', 'accel_a'],
      isValid: (v, userIds) => v['accel_a']! != 0,
      calculate: (v) => v['force_F']! / v['accel_a']!,
    ),
    Formula(
      id: 'newton_2nd_accel',
      groupName: 'Newton 2. Yasası',
      description: 'İvme Hesabı',
      groupNameAr: 'قانون نيوتن الثاني',
      descriptionAr: 'حساب التسارع',
      latex: 'a = F / m',
      targetQuantityId: 'accel_a',
      requiredQuantityIds: ['force_F', 'mass_m'],
      isValid: (v, userIds) => v['mass_m']! != 0,
      calculate: (v) => v['force_F']! / v['mass_m']!,
    ),

    // ==========================================
    // 4. AĞIRLIK (W = m * g)
    // ==========================================
    Formula(
      id: 'gravity_weight',
      groupName: 'Ağırlık Hesabı',
      description: 'Ağırlık Hesabı',
      groupNameAr: 'حساب الوزن',
      descriptionAr: 'حساب الوزن',
      latex: 'W = m \\cdot g',
      targetQuantityId: 'weight_W',
      requiredQuantityIds: ['mass_m', 'gravity_g'],
      calculate: (v) => v['mass_m']! * v['gravity_g']!,
    ),
    Formula(
      id: 'gravity_mass_from_weight',
      groupName: 'Ağırlık Hesabı',
      description: 'Kütle Hesabı',
      groupNameAr: 'حساب الوزن',
      descriptionAr: 'حساب الكتلة',
      latex: 'm = W / g',
      targetQuantityId: 'mass_m',
      requiredQuantityIds: ['weight_W', 'gravity_g'],
      isValid: (v, userIds) => v['gravity_g']! != 0,
      calculate: (v) => v['weight_W']! / v['gravity_g']!,
    ),
    Formula(
      id: 'gravity_g_from_weight',
      groupName: 'Ağırlık Hesabı',
      description: 'Yerçekimi İvmesi Hesabı',
      groupNameAr: 'حساب الوزن',
      descriptionAr: 'حساب تسارع الجاذبية',
      latex: 'g = W / m',
      targetQuantityId: 'gravity_g',
      requiredQuantityIds: ['weight_W', 'mass_m'],
      isValid: (v, userIds) => v['mass_m']! != 0,
      calculate: (v) => v['weight_W']! / v['mass_m']!,
    ),

    // ==========================================
    // 5. MEKANİK İŞ (W = F * d)
    // ==========================================
    Formula(
      id: 'work_from_force_dist',
      groupName: 'Mekanik İş',
      description: 'İş Hesabı',
      groupNameAr: 'الشغل الميكانيكي',
      descriptionAr: 'حساب الشغل',
      latex: 'W = F \\cdot d',
      targetQuantityId: 'work_W',
      requiredQuantityIds: ['force_F', 'distance_d'],
      calculate: (v) => v['force_F']! * v['distance_d']!,
    ),
    Formula(
      id: 'force_from_work_dist',
      groupName: 'Mekanik İş',
      description: 'Kuvvet Hesabı',
      groupNameAr: 'الشغل الميكانيكي',
      descriptionAr: 'حساب القوة',
      latex: 'F = W / d',
      targetQuantityId: 'force_F',
      requiredQuantityIds: ['work_W', 'distance_d'],
      isValid: (v, userIds) => v['distance_d']! != 0,
      calculate: (v) => v['work_W']! / v['distance_d']!,
    ),
    Formula(
      id: 'dist_from_work_force',
      groupName: 'Mekanik İş',
      description: 'Yol Hesabı',
      groupNameAr: 'الشغل الميكانيكي',
      descriptionAr: 'حساب المسافة',
      latex: 'd = W / F',
      targetQuantityId: 'distance_d',
      requiredQuantityIds: ['work_W', 'force_F'],
      isValid: (v, userIds) => v['force_F']! != 0,
      calculate: (v) => v['work_W']! / v['force_F']!,
    ),

    // ==========================================
    // 6. KİNETİK ENERJİ (Ek = 0.5 * m * v^2)
    // ==========================================
    Formula(
      id: 'kinetic_energy_Ek',
      groupName: 'Kinetik Enerji',
      description: 'Kinetik Enerji Hesabı',
      groupNameAr: 'طاقة الحركة',
      descriptionAr: 'حساب طاقة الحركة',
      latex: 'E_k = \\frac{1}{2} m v^2',
      targetQuantityId: 'energy_Ek',
      requiredQuantityIds: ['mass_m', 'velocity_v'],
      calculate: (v) => 0.5 * v['mass_m']! * math.pow(v['velocity_v']!, 2),
    ),
    Formula(
      id: 'kinetic_energy_velocity',
      groupName: 'Kinetik Enerji',
      description: 'Hız Hesabı',
      groupNameAr: 'طاقة الحركة',
      descriptionAr: 'حساب السرعة',
      latex: 'v = \\sqrt{\\frac{2 E_k}{m}}',
      targetQuantityId: 'velocity_v',
      requiredQuantityIds: ['energy_Ek', 'mass_m'],
      isValid: (v, userIds) => v['mass_m']! > 0 && (2 * v['energy_Ek']! / v['mass_m']!) >= 0,
      calculate: (v) => math.sqrt((2 * v['energy_Ek']!) / v['mass_m']!),
    ),
    Formula(
      id: 'kinetic_energy_mass',
      groupName: 'Kinetik Enerji',
      description: 'Kütle Hesabı',
      groupNameAr: 'طاقة الحركة',
      descriptionAr: 'حساب الكتلة',
      latex: 'm = \\frac{2 E_k}{v^2}',
      targetQuantityId: 'mass_m',
      requiredQuantityIds: ['energy_Ek', 'velocity_v'],
      isValid: (v, userIds) => v['velocity_v']! != 0,
      calculate: (v) => (2 * v['energy_Ek']!) / math.pow(v['velocity_v']!, 2),
    ),

    // ==========================================
    // 7. POTANSİYEL ENERJİ (Ep = m * g * d)
    // ==========================================
    Formula(
      id: 'potential_energy_Ep',
      groupName: 'Potansiyel Enerji',
      description: 'Potansiyel Enerji Hesabı',
      groupNameAr: 'طاقة الوضع',
      descriptionAr: 'حساب طاقة الوضع',
      latex: 'E_p = m \\cdot g \\cdot d',
      targetQuantityId: 'energy_Ep',
      requiredQuantityIds: ['mass_m', 'gravity_g', 'distance_d'],
      calculate: (v) => v['mass_m']! * v['gravity_g']! * v['distance_d']!,
    ),
    Formula(
      id: 'potential_energy_dist',
      groupName: 'Potansiyel Enerji',
      description: 'Yükseklik Hesabı',
      groupNameAr: 'طاقة الوضع',
      descriptionAr: 'حساب الارتفاع',
      latex: 'd = E_p / (m \\cdot g)',
      targetQuantityId: 'distance_d',
      requiredQuantityIds: ['energy_Ep', 'mass_m', 'gravity_g'],
      isValid: (v, userIds) => (v['mass_m']! * v['gravity_g']!) != 0,
      calculate: (v) => v['energy_Ep']! / (v['mass_m']! * v['gravity_g']!),
    ),
    Formula(
      id: 'potential_energy_mass',
      groupName: 'Potansiyel Enerji',
      description: 'Kütle Hesabı',
      groupNameAr: 'طاقة الوضع',
      descriptionAr: 'حساب الكتلة',
      latex: 'm = E_p / (g \\cdot d)',
      targetQuantityId: 'mass_m',
      requiredQuantityIds: ['energy_Ep', 'gravity_g', 'distance_d'],
      isValid: (v, userIds) => (v['gravity_g']! * v['distance_d']!) != 0,
      calculate: (v) => v['energy_Ep']! / (v['gravity_g']! * v['distance_d']!),
    ),

    // ==========================================
    // 8. MEKANİK GÜÇ (P = W / t)
    // ==========================================
    Formula(
      id: 'power_from_work_time',
      groupName: 'Güç',
      description: 'Güç Hesabı',
      groupNameAr: 'القدرة',
      descriptionAr: 'حساب القدرة',
      latex: 'P = W / t',
      targetQuantityId: 'power_P',
      requiredQuantityIds: ['work_W', 'time_t'],
      isValid: (v, userIds) => v['time_t']! != 0,
      calculate: (v) => v['work_W']! / v['time_t']!,
    ),
    Formula(
      id: 'work_from_power_time',
      groupName: 'Güç',
      description: 'İş Hesabı',
      groupNameAr: 'القدرة',
      descriptionAr: 'حساب الشغل',
      latex: 'W = P \\cdot t',
      targetQuantityId: 'work_W',
      requiredQuantityIds: ['power_P', 'time_t'],
      calculate: (v) => v['power_P']! * v['time_t']!,
    ),
    Formula(
      id: 'time_from_work_power',
      groupName: 'Güç',
      description: 'Zaman Hesabı',
      groupNameAr: 'القدرة',
      descriptionAr: 'حساب الزمن',
      latex: 't = W / P',
      targetQuantityId: 'time_t',
      requiredQuantityIds: ['work_W', 'power_P'],
      isValid: (v, userIds) => v['power_P']! != 0,
      calculate: (v) => v['work_W']! / v['power_P']!,
    ),

    // ==========================================
    // 9. BASINÇ (P = F / A)
    // ==========================================
    Formula(
      id: 'pressure_from_force_area',
      groupName: 'Basınç',
      description: 'Basınç Hesabı',
      groupNameAr: 'الضغط',
      descriptionAr: 'حساب الضغط',
      latex: 'P = F / A',
      targetQuantityId: 'pressure_P',
      requiredQuantityIds: ['force_F', 'area_A'],
      isValid: (v, userIds) => v['area_A']! != 0,
      calculate: (v) => v['force_F']! / v['area_A']!,
    ),
    Formula(
      id: 'force_from_pressure_area',
      groupName: 'Basınç',
      description: 'Kuvvet Hesabı',
      groupNameAr: 'الضغط',
      descriptionAr: 'حساب القوة',
      latex: 'F = P \\cdot A',
      targetQuantityId: 'force_F',
      requiredQuantityIds: ['pressure_P', 'area_A'],
      calculate: (v) => v['pressure_P']! * v['area_A']!,
    ),
    Formula(
      id: 'area_from_pressure_force',
      groupName: 'Basınç',
      description: 'Alan Hesabı',
      groupNameAr: 'الضغط',
      descriptionAr: 'حساب المساحة',
      latex: 'A = F / P',
      targetQuantityId: 'area_A',
      requiredQuantityIds: ['force_F', 'pressure_P'],
      isValid: (v, userIds) => v['pressure_P']! != 0,
      calculate: (v) => v['force_F']! / v['pressure_P']!,
    ),

    // ==========================================
    // 10. MOMENTUM (p = m * v)
    // ==========================================
    Formula(
      id: 'momentum_from_mass_vel',
      groupName: 'Momentum',
      description: 'Momentum Hesabı',
      groupNameAr: 'كمية الحركة',
      descriptionAr: 'حساب كمية الحركة',
      latex: 'p = m \\cdot v',
      targetQuantityId: 'momentum_p',
      requiredQuantityIds: ['mass_m', 'velocity_v'],
      calculate: (v) => v['mass_m']! * v['velocity_v']!,
    ),
    Formula(
      id: 'vel_from_momentum_mass',
      groupName: 'Momentum',
      description: 'Hız Hesabı',
      groupNameAr: 'كمية الحركة',
      descriptionAr: 'حساب السرعة',
      latex: 'v = p / m',
      targetQuantityId: 'velocity_v',
      requiredQuantityIds: ['momentum_p', 'mass_m'],
      isValid: (v, userIds) => v['mass_m']! != 0,
      calculate: (v) => v['momentum_p']! / v['mass_m']!,
    ),
    Formula(
      id: 'mass_from_momentum_vel',
      groupName: 'Momentum',
      description: 'Kütle Hesabı',
      groupNameAr: 'كمية الحركة',
      descriptionAr: 'حساب الكتلة',
      latex: 'm = p / v',
      targetQuantityId: 'mass_m',
      requiredQuantityIds: ['momentum_p', 'velocity_v'],
      isValid: (v, userIds) => v['velocity_v']! != 0,
      calculate: (v) => v['momentum_p']! / v['velocity_v']!,
    ),

    // ==========================================
    // 10.1 İTİŞ / İMPULS (I = F * dt)
    // ==========================================
    Formula(
      id: 'impulse_from_force_time',
      groupName: 'İtiş (İmpuls)',
      groupNameEn: 'Impulse',
      description: 'İtiş Hesabı',
      descriptionEn: 'Impulse Calculation',
      groupNameAr: 'الدفع (الاندفاع)',
      descriptionAr: 'حساب الدفع',
      latex: 'I = F \\cdot \\Delta t',
      targetQuantityId: 'impulse_I',
      requiredQuantityIds: ['force_F', 'time_t'],
      // Kuvvetin yönü sabitken geçerlidir; dairesel harekette kullanılmaz
      isValid: (v, userIds) => !userIds.contains('radius_r'),
      calculate: (v) => v['force_F']! * v['time_t']!,
    ),
    Formula(
      id: 'force_from_impulse_time',
      groupName: 'İtiş (İmpuls)',
      groupNameEn: 'Impulse',
      description: 'Kuvvet Hesabı',
      descriptionEn: 'Force Calculation',
      groupNameAr: 'الدفع (الاندفاع)',
      descriptionAr: 'حساب القوة',
      latex: 'F = I / \\Delta t',
      targetQuantityId: 'force_F',
      requiredQuantityIds: ['impulse_I', 'time_t'],
      isValid: (v, userIds) => v['time_t']! != 0,
      calculate: (v) => v['impulse_I']! / v['time_t']!,
    ),
    Formula(
      id: 'time_from_impulse_force',
      groupName: 'İtiş (İmpuls)',
      groupNameEn: 'Impulse',
      description: 'Etki Süresi Hesabı',
      descriptionEn: 'Interaction Time Calculation',
      groupNameAr: 'الدفع (الاندفاع)',
      descriptionAr: 'حساب زمن التأثير',
      latex: '\\Delta t = I / F',
      targetQuantityId: 'time_t',
      requiredQuantityIds: ['impulse_I', 'force_F'],
      isValid: (v, userIds) => v['force_F']! != 0,
      calculate: (v) => v['impulse_I']! / v['force_F']!,
    ),

    // ==========================================
    // 11. ÖZKÜTLE (ρ = m / V)
    // ==========================================
    Formula(
      id: 'density_from_mass_vol',
      groupName: 'Özkütle',
      description: 'Özkütle Hesabı',
      groupNameAr: 'الكثافة',
      descriptionAr: 'حساب الكثافة',
      latex: '\\rho = m / V',
      targetQuantityId: 'density_rho',
      requiredQuantityIds: ['mass_m', 'volume_V'],
      isValid: (v, userIds) => v['volume_V']! != 0,
      calculate: (v) => v['mass_m']! / v['volume_V']!,
    ),
    Formula(
      id: 'mass_from_density_vol',
      groupName: 'Özkütle',
      description: 'Kütle Hesabı',
      groupNameAr: 'الكثافة',
      descriptionAr: 'حساب الكتلة',
      latex: 'm = \\rho \\cdot V',
      targetQuantityId: 'mass_m',
      requiredQuantityIds: ['density_rho', 'volume_V'],
      calculate: (v) => v['density_rho']! * v['volume_V']!,
    ),
    Formula(
      id: 'vol_from_density_mass',
      groupName: 'Özkütle',
      description: 'Hacim Hesabı',
      groupNameAr: 'الكثافة',
      descriptionAr: 'حساب الحجم',
      latex: 'V = m / \\rho',
      targetQuantityId: 'volume_V',
      requiredQuantityIds: ['mass_m', 'density_rho'],
      isValid: (v, userIds) => v['density_rho']! != 0,
      calculate: (v) => v['mass_m']! / v['density_rho']!,
    ),

    // ==========================================
    // 12. OHM YASASI (V = I * R)
    // ==========================================
    Formula(
      id: 'ohm_voltage',
      groupName: 'Ohm Yasası',
      description: 'Gerilim Hesabı',
      groupNameAr: 'قانون أوم',
      descriptionAr: 'حساب فرق الجهد',
      latex: 'V = I \\cdot R',
      targetQuantityId: 'voltage_V',
      requiredQuantityIds: ['current_I', 'resistance_R'],
      calculate: (v) => v['current_I']! * v['resistance_R']!,
    ),
    Formula(
      id: 'ohm_current',
      groupName: 'Ohm Yasası',
      description: 'Akım Hesabı',
      groupNameAr: 'قانون أوم',
      descriptionAr: 'حساب التيار',
      latex: 'I = V / R',
      targetQuantityId: 'current_I',
      requiredQuantityIds: ['voltage_V', 'resistance_R'],
      isValid: (v, userIds) => v['resistance_R']! != 0,
      calculate: (v) => v['voltage_V']! / v['resistance_R']!,
    ),
    Formula(
      id: 'ohm_resistance',
      groupName: 'Ohm Yasası',
      description: 'Direnç Hesabı',
      groupNameAr: 'قانون أوم',
      descriptionAr: 'حساب المقاومة',
      latex: 'R = V / I',
      targetQuantityId: 'resistance_R',
      requiredQuantityIds: ['voltage_V', 'current_I'],
      isValid: (v, userIds) => v['current_I']! != 0,
      calculate: (v) => v['voltage_V']! / v['current_I']!,
    ),

    // ==========================================
    // 13. ELEKTRİKSEL GÜÇ (P = V * I)
    // ==========================================
    Formula(
      id: 'electric_power_from_VI',
      groupName: 'Elektriksel Güç',
      description: 'Güç Hesabı',
      groupNameAr: 'القدرة الكهربائية',
      descriptionAr: 'حساب القدرة',
      latex: 'P = V \\cdot I',
      targetQuantityId: 'power_P',
      requiredQuantityIds: ['voltage_V', 'current_I'],
      calculate: (v) => v['voltage_V']! * v['current_I']!,
    ),
    Formula(
      id: 'voltage_from_PI',
      groupName: 'Elektriksel Güç',
      description: 'Gerilim Hesabı',
      groupNameAr: 'القدرة الكهربائية',
      descriptionAr: 'حساب فرق الجهد',
      latex: 'V = P / I',
      targetQuantityId: 'voltage_V',
      requiredQuantityIds: ['power_P', 'current_I'],
      isValid: (v, userIds) => v['current_I']! != 0,
      calculate: (v) => v['power_P']! / v['current_I']!,
    ),
    Formula(
      id: 'current_from_PV',
      groupName: 'Elektriksel Güç',
      description: 'Akım Hesabı',
      groupNameAr: 'القدرة الكهربائية',
      descriptionAr: 'حساب التيار',
      latex: 'I = P / V',
      targetQuantityId: 'current_I',
      requiredQuantityIds: ['power_P', 'voltage_V'],
      isValid: (v, userIds) => v['voltage_V']! != 0,
      calculate: (v) => v['power_P']! / v['voltage_V']!,
    ),

    // ==========================================
    // 14. ELEKTRİKSEL YÜK (q = I * t)
    // ==========================================
    Formula(
      id: 'charge_from_It',
      groupName: 'Elektriksel Yük',
      description: 'Yük Hesabı',
      groupNameAr: 'الشحنة الكهربائية',
      descriptionAr: 'حساب الشحنة',
      latex: 'q = I \\cdot t',
      targetQuantityId: 'charge_q',
      requiredQuantityIds: ['current_I', 'time_t'],
      calculate: (v) => v['current_I']! * v['time_t']!,
    ),
    Formula(
      id: 'current_from_qt',
      groupName: 'Elektriksel Yük',
      description: 'Akım Hesabı',
      groupNameAr: 'الشحنة الكهربائية',
      descriptionAr: 'حساب التيار',
      latex: 'I = q / t',
      targetQuantityId: 'current_I',
      requiredQuantityIds: ['charge_q', 'time_t'],
      isValid: (v, userIds) => v['time_t']! != 0,
      calculate: (v) => v['charge_q']! / v['time_t']!,
    ),
    Formula(
      id: 'time_from_qI',
      groupName: 'Elektriksel Yük',
      description: 'Zaman Hesabı',
      groupNameAr: 'الشحنة الكهربائية',
      descriptionAr: 'حساب الزمن',
      latex: 't = q / I',
      targetQuantityId: 'time_t',
      requiredQuantityIds: ['charge_q', 'current_I'],
      isValid: (v, userIds) => v['current_I']! != 0,
      calculate: (v) => v['charge_q']! / v['current_I']!,
    ),

    // ==========================================
    // 15. İLK HIZLI İVMELİ HAREKET (v = v0 + a·t)
    // ==========================================
    Formula(
      id: 'kinematics_vel_from_v0at',
      groupName: 'İvmeli Hareket (İlk Hızlı)',
      groupNameEn: 'Accelerated Motion (Initial Velocity)',
      description: 'Son Hız Hesabı',
      descriptionEn: 'Final Velocity Calculation',
      groupNameAr: 'الحركة بتسارع (بسرعة ابتدائية)',
      descriptionAr: 'حساب السرعة النهائية',
      latex: 'v = v_0 + a \\cdot t',
      targetQuantityId: 'velocity_v',
      requiredQuantityIds: ['initialVelocity_v0', 'accel_a', 'time_t'],
      isValid: (v, userIds) => !userIds.contains('radius_r'),
      calculate: (v) =>
          v['initialVelocity_v0']! + v['accel_a']! * v['time_t']!,
    ),
    Formula(
      id: 'kinematics_v0_from_vat',
      groupName: 'İvmeli Hareket (İlk Hızlı)',
      groupNameEn: 'Accelerated Motion (Initial Velocity)',
      description: 'İlk Hız Hesabı',
      descriptionEn: 'Initial Velocity Calculation',
      groupNameAr: 'الحركة بتسارع (بسرعة ابتدائية)',
      descriptionAr: 'حساب السرعة الابتدائية',
      latex: 'v_0 = v - a \\cdot t',
      targetQuantityId: 'initialVelocity_v0',
      requiredQuantityIds: ['velocity_v', 'accel_a', 'time_t'],
      isValid: (v, userIds) => !userIds.contains('radius_r'),
      calculate: (v) => v['velocity_v']! - v['accel_a']! * v['time_t']!,
    ),
    Formula(
      id: 'kinematics_v0_from_dat',
      groupName: 'İvmeli Hareket (İlk Hızlı)',
      groupNameEn: 'Accelerated Motion (Initial Velocity)',
      description: 'İlk Hız Hesabı (Yol ve Zamandan)',
      descriptionEn: 'Initial Velocity (from Distance and Time)',
      groupNameAr: 'الحركة بتسارع (بسرعة ابتدائية)',
      descriptionAr: 'حساب السرعة الابتدائية (من المسافة والزمن)',
      latex: 'v_0 = \\frac{d - \\frac{1}{2} a \\cdot t^2}{t}',
      targetQuantityId: 'initialVelocity_v0',
      requiredQuantityIds: ['distance_d', 'accel_a', 'time_t'],
      isValid: (v, userIds) =>
          v['time_t']! != 0 && !userIds.contains('radius_r'),
      calculate: (v) =>
          (v['distance_d']! - 0.5 * v['accel_a']! * math.pow(v['time_t']!, 2)) /
          v['time_t']!,
    ),
    Formula(
      id: 'kinematics_time_from_vv0a',
      groupName: 'İvmeli Hareket (İlk Hızlı)',
      groupNameEn: 'Accelerated Motion (Initial Velocity)',
      description: 'Zaman Hesabı',
      descriptionEn: 'Time Calculation',
      groupNameAr: 'الحركة بتسارع (بسرعة ابتدائية)',
      descriptionAr: 'حساب الزمن',
      latex: 't = (v - v_0) / a',
      targetQuantityId: 'time_t',
      requiredQuantityIds: ['velocity_v', 'initialVelocity_v0', 'accel_a'],
      isValid: (v, userIds) => !userIds.contains('radius_r') &&
          (v['accel_a']! != 0),
      calculate: (v) =>
          (v['velocity_v']! - v['initialVelocity_v0']!) / v['accel_a']!,
    ),
    Formula(
      id: 'kinematics_accel_from_vv0t',
      groupName: 'İvmeli Hareket (İlk Hızlı)',
      groupNameEn: 'Accelerated Motion (Initial Velocity)',
      description: 'İvme Hesabı',
      descriptionEn: 'Acceleration Calculation',
      groupNameAr: 'الحركة بتسارع (بسرعة ابتدائية)',
      descriptionAr: 'حساب التسارع',
      latex: 'a = (v - v_0) / t',
      targetQuantityId: 'accel_a',
      requiredQuantityIds: ['velocity_v', 'initialVelocity_v0', 'time_t'],
      isValid: (v, userIds) => !userIds.contains('radius_r') &&
          (v['time_t']! != 0),
      calculate: (v) =>
          (v['velocity_v']! - v['initialVelocity_v0']!) / v['time_t']!,
    ),
    Formula(
      id: 'kinematics_dist_from_v0at',
      groupName: 'İvmeli Hareket (İlk Hızlı)',
      groupNameEn: 'Accelerated Motion (Initial Velocity)',
      description: 'Yol Hesabı',
      descriptionEn: 'Distance Calculation',
      groupNameAr: 'الحركة بتسارع (بسرعة ابتدائية)',
      descriptionAr: 'حساب المسافة',
      latex: 'd = v_0 \\cdot t + \\frac{1}{2} a \\cdot t^2',
      targetQuantityId: 'distance_d',
      requiredQuantityIds: ['initialVelocity_v0', 'accel_a', 'time_t'],
      isValid: (v, userIds) => !userIds.contains('radius_r'),
      calculate: (v) =>
          v['initialVelocity_v0']! * v['time_t']! +
          0.5 * v['accel_a']! * math.pow(v['time_t']!, 2),
    ),
    Formula(
      id: 'kinematics_vel_from_v0ad',
      groupName: 'İvmeli Hareket (İlk Hızlı)',
      groupNameEn: 'Accelerated Motion (Initial Velocity)',
      description: 'Son Hız Hesabı (Zamansız)',
      descriptionEn: 'Final Velocity (Timeless)',
      groupNameAr: 'الحركة بتسارع (بسرعة ابتدائية)',
      descriptionAr: 'حساب السرعة النهائية (دون استخدام الزمن)',
      latex: 'v = \\sqrt{v_0^2 + 2 a d}',
      targetQuantityId: 'velocity_v',
      requiredQuantityIds: ['initialVelocity_v0', 'accel_a', 'distance_d'],
      isValid: (v, userIds) =>
          !userIds.contains('radius_r') &&
          (math.pow(v['initialVelocity_v0']!, 2) +
                  2 * v['accel_a']! * v['distance_d']!) >=
              0,
      calculate: (v) => math.sqrt(
          math.pow(v['initialVelocity_v0']!, 2) +
              2 * v['accel_a']! * v['distance_d']!),
    ),
    Formula(
      id: 'kinematics_v0_from_vad',
      groupName: 'İvmeli Hareket (İlk Hızlı)',
      groupNameEn: 'Accelerated Motion (Initial Velocity)',
      description: 'İlk Hız Hesabı (Zamansız)',
      descriptionEn: 'Initial Velocity (Timeless)',
      groupNameAr: 'الحركة بتسارع (بسرعة ابتدائية)',
      descriptionAr: 'حساب السرعة الابتدائية (دون استخدام الزمن)',
      latex: 'v_0 = \\sqrt{v^2 - 2 a d}',
      targetQuantityId: 'initialVelocity_v0',
      requiredQuantityIds: ['velocity_v', 'accel_a', 'distance_d'],
      isValid: (v, userIds) =>
          !userIds.contains('radius_r') &&
          (math.pow(v['velocity_v']!, 2) -
                  2 * v['accel_a']! * v['distance_d']!) >=
              0,
      calculate: (v) => math.sqrt(
          math.pow(v['velocity_v']!, 2) -
              2 * v['accel_a']! * v['distance_d']!),
    ),
    Formula(
      id: 'kinematics_accel_from_vv0d',
      groupName: 'İvmeli Hareket (İlk Hızlı)',
      groupNameEn: 'Accelerated Motion (Initial Velocity)',
      description: 'İvme Hesabı (Zamansız)',
      descriptionEn: 'Acceleration (Timeless)',
      groupNameAr: 'الحركة بتسارع (بسرعة ابتدائية)',
      descriptionAr: 'حساب التسارع (دون استخدام الزمن)',
      latex: 'a = (v^2 - v_0^2) / (2d)',
      targetQuantityId: 'accel_a',
      requiredQuantityIds: ['velocity_v', 'initialVelocity_v0', 'distance_d'],
      isValid: (v, userIds) => !userIds.contains('radius_r') &&
          (v['distance_d']! != 0),
      calculate: (v) =>
          (math.pow(v['velocity_v']!, 2) -
              math.pow(v['initialVelocity_v0']!, 2)) /
          (2 * v['distance_d']!),
    ),
    Formula(
      id: 'kinematics_dist_from_vv0a',
      groupName: 'İvmeli Hareket (İlk Hızlı)',
      groupNameEn: 'Accelerated Motion (Initial Velocity)',
      description: 'Yol Hesabı (Zamansız)',
      descriptionEn: 'Distance (Timeless)',
      groupNameAr: 'الحركة بتسارع (بسرعة ابتدائية)',
      descriptionAr: 'حساب المسافة (دون استخدام الزمن)',
      latex: 'd = (v^2 - v_0^2) / (2a)',
      targetQuantityId: 'distance_d',
      requiredQuantityIds: ['velocity_v', 'initialVelocity_v0', 'accel_a'],
      isValid: (v, userIds) => !userIds.contains('radius_r') &&
          (v['accel_a']! != 0),
      calculate: (v) =>
          (math.pow(v['velocity_v']!, 2) -
              math.pow(v['initialVelocity_v0']!, 2)) /
          (2 * v['accel_a']!),
    ),

    // ==========================================
    // 16. YAY - HOOKE YASASI (F = k·x)
    // ==========================================
    Formula(
      id: 'spring_force',
      groupName: 'Yay (Hooke Yasası)',
      groupNameEn: 'Spring (Hooke\'s Law)',
      description: 'Yay Kuvveti Hesabı',
      descriptionEn: 'Spring Force Calculation',
      groupNameAr: 'النابض (قانون هوك)',
      descriptionAr: 'حساب قوة النابض',
      latex: 'F = k \\cdot x',
      targetQuantityId: 'force_F',
      requiredQuantityIds: ['springConstant_k', 'springExtension_x'],
      calculate: (v) => v['springConstant_k']! * v['springExtension_x']!,
    ),
    Formula(
      id: 'spring_constant',
      groupName: 'Yay (Hooke Yasası)',
      groupNameEn: 'Spring (Hooke\'s Law)',
      description: 'Yay Sabiti Hesabı',
      descriptionEn: 'Spring Constant Calculation',
      groupNameAr: 'النابض (قانون هوك)',
      descriptionAr: 'حساب ثابت النابض',
      latex: 'k = F / x',
      targetQuantityId: 'springConstant_k',
      requiredQuantityIds: ['force_F', 'springExtension_x'],
      isValid: (v, userIds) => v['springExtension_x']! != 0,
      calculate: (v) => v['force_F']! / v['springExtension_x']!,
    ),
    Formula(
      id: 'spring_extension',
      groupName: 'Yay (Hooke Yasası)',
      groupNameEn: 'Spring (Hooke\'s Law)',
      description: 'Uzama Hesabı',
      descriptionEn: 'Extension Calculation',
      groupNameAr: 'النابض (قانون هوك)',
      descriptionAr: 'حساب الاستطالة',
      latex: 'x = F / k',
      targetQuantityId: 'springExtension_x',
      requiredQuantityIds: ['force_F', 'springConstant_k'],
      isValid: (v, userIds) => v['springConstant_k']! != 0,
      calculate: (v) => v['force_F']! / v['springConstant_k']!,
    ),

    // ==========================================
    // 17. DÜZGÜN ÇEMBERSEL HAREKET (a = v²/r)
    // ==========================================
    Formula(
      id: 'centripetal_accel',
      groupName: 'Düzgün Çembersel Hareket',
      groupNameEn: 'Uniform Circular Motion',
      description: 'Merkezcil İvme Hesabı',
      descriptionEn: 'Centripetal Acceleration Calculation',
      groupNameAr: 'الحركة الدائرية المنتظمة',
      descriptionAr: 'حساب التسارع المركزي',
      latex: 'a = v^2 / r',
      targetQuantityId: 'accel_a',
      requiredQuantityIds: ['velocity_v', 'radius_r'],
      isValid: (v, userIds) => v['radius_r']! != 0,
      calculate: (v) => math.pow(v['velocity_v']!, 2) / v['radius_r']!,
    ),
    Formula(
      id: 'centripetal_velocity',
      groupName: 'Düzgün Çembersel Hareket',
      groupNameEn: 'Uniform Circular Motion',
      description: 'Çizgisel Hız Hesabı',
      descriptionEn: 'Tangential Velocity Calculation',
      groupNameAr: 'الحركة الدائرية المنتظمة',
      descriptionAr: 'حساب السرعة الخطية',
      latex: 'v = \\sqrt{a \\cdot r}',
      targetQuantityId: 'velocity_v',
      requiredQuantityIds: ['accel_a', 'radius_r'],
      isValid: (v, userIds) => (v['accel_a']! * v['radius_r']!) >= 0,
      calculate: (v) => math.sqrt(v['accel_a']! * v['radius_r']!),
    ),
    Formula(
      id: 'centripetal_radius',
      groupName: 'Düzgün Çembersel Hareket',
      groupNameEn: 'Uniform Circular Motion',
      description: 'Yarıçap Hesabı',
      descriptionEn: 'Radius Calculation',
      groupNameAr: 'الحركة الدائرية المنتظمة',
      descriptionAr: 'حساب نصف القطر',
      latex: 'r = v^2 / a',
      targetQuantityId: 'radius_r',
      requiredQuantityIds: ['velocity_v', 'accel_a'],
      isValid: (v, userIds) => v['accel_a']! != 0,
      calculate: (v) => math.pow(v['velocity_v']!, 2) / v['accel_a']!,
    ),
    Formula(
      id: 'centripetal_force',
      groupName: 'Düzgün Çembersel Hareket',
      groupNameEn: 'Uniform Circular Motion',
      description: 'Merkezcil Kuvvet Hesabı',
      descriptionEn: 'Centripetal Force Calculation',
      groupNameAr: 'الحركة الدائرية المنتظمة',
      descriptionAr: 'حساب القوة المركزية',
      latex: 'F = \\frac{m v^2}{r}',
      targetQuantityId: 'force_F',
      requiredQuantityIds: ['mass_m', 'velocity_v', 'radius_r'],
      isValid: (v, userIds) => v['radius_r']! != 0,
      calculate: (v) =>
          v['mass_m']! * math.pow(v['velocity_v']!, 2) / v['radius_r']!,
    ),

    // ==========================================
    // 18. SÜRTÜNME KUVVETİ (Ff = μ·N)
    // ==========================================
    Formula(
      id: 'friction_force',
      groupName: 'Sürtünme Kuvveti',
      groupNameEn: 'Friction Force',
      description: 'Sürtünme Kuvveti Hesabı',
      descriptionEn: 'Friction Force Calculation',
      groupNameAr: 'قوة الاحتكاك',
      descriptionAr: 'حساب قوة الاحتكاك',
      latex: 'F_f = \\mu \\cdot N',
      targetQuantityId: 'frictionForce_Ff',
      requiredQuantityIds: ['frictionCoefficient_mu', 'normalForce_N'],
      calculate: (v) => v['frictionCoefficient_mu']! * v['normalForce_N']!,
    ),
    Formula(
      id: 'friction_coefficient',
      groupName: 'Sürtünme Kuvveti',
      groupNameEn: 'Friction Force',
      description: 'Sürtünme Katsayısı Hesabı',
      descriptionEn: 'Friction Coefficient Calculation',
      groupNameAr: 'قوة الاحتكاك',
      descriptionAr: 'حساب معامل الاحتكاك',
      latex: '\\mu = F_f / N',
      targetQuantityId: 'frictionCoefficient_mu',
      requiredQuantityIds: ['frictionForce_Ff', 'normalForce_N'],
      isValid: (v, userIds) => v['normalForce_N']! != 0,
      calculate: (v) => v['frictionForce_Ff']! / v['normalForce_N']!,
    ),
    Formula(
      id: 'normal_force_from_friction',
      groupName: 'Sürtünme Kuvveti',
      groupNameEn: 'Friction Force',
      description: 'Normal Kuvvet Hesabı',
      descriptionEn: 'Normal Force Calculation',
      groupNameAr: 'قوة الاحتكاك',
      descriptionAr: 'حساب القوة العمودية',
      latex: 'N = F_f / \\mu',
      targetQuantityId: 'normalForce_N',
      requiredQuantityIds: ['frictionForce_Ff', 'frictionCoefficient_mu'],
      isValid: (v, userIds) => v['frictionCoefficient_mu']! != 0,
      calculate: (v) => v['frictionForce_Ff']! / v['frictionCoefficient_mu']!,
    ),

    // ==========================================
    // 19. EVRENSEL KÜTLE ÇEKİMİ (F = G·m·M/r²)
    // ==========================================
    Formula(
      id: 'gravitation_force',
      groupName: 'Evrensel Kütle Çekimi',
      groupNameEn: 'Universal Gravitation',
      description: 'Çekim Kuvveti Hesabı',
      descriptionEn: 'Gravitational Force Calculation',
      groupNameAr: 'قانون الجذب العام',
      descriptionAr: 'حساب قوة الجذب',
      latex: 'F = G \\frac{m \\cdot M}{r^2}',
      targetQuantityId: 'force_F',
      requiredQuantityIds: ['mass_m', 'secondMass_M', 'gravDistance_r'],
      isValid: (v, userIds) => v['gravDistance_r']! != 0,
      calculate: (v) =>
          6.674e-11 *
          v['mass_m']! *
          v['secondMass_M']! /
          math.pow(v['gravDistance_r']!, 2),
    ),
    Formula(
      id: 'gravitation_mass2',
      groupName: 'Evrensel Kütle Çekimi',
      groupNameEn: 'Universal Gravitation',
      description: 'İkinci Kütle Hesabı',
      descriptionEn: 'Second Mass Calculation',
      groupNameAr: 'قانون الجذب العام',
      descriptionAr: 'حساب الكتلة الثانية',
      latex: 'M = \\frac{F r^2}{G \\cdot m}',
      targetQuantityId: 'secondMass_M',
      requiredQuantityIds: ['force_F', 'gravDistance_r', 'mass_m'],
      isValid: (v, userIds) => v['mass_m']! != 0,
      calculate: (v) =>
          v['force_F']! *
          math.pow(v['gravDistance_r']!, 2) /
          (6.674e-11 * v['mass_m']!),
    ),
    Formula(
      id: 'gravitation_radius',
      groupName: 'Evrensel Kütle Çekimi',
      groupNameEn: 'Universal Gravitation',
      description: 'Uzaklık Hesabı',
      descriptionEn: 'Distance Calculation',
      groupNameAr: 'قانون الجذب العام',
      descriptionAr: 'حساب المسافة بين الجسمين',
      latex: 'r = \\sqrt{\\frac{G \\cdot m \\cdot M}{F}}',
      targetQuantityId: 'gravDistance_r',
      requiredQuantityIds: ['mass_m', 'secondMass_M', 'force_F'],
      isValid: (v, userIds) =>
          v['force_F']! != 0 &&
          (6.674e-11 * v['mass_m']! * v['secondMass_M']! / v['force_F']!) >= 0,
      calculate: (v) => math.sqrt(
          6.674e-11 * v['mass_m']! * v['secondMass_M']! / v['force_F']!),
    ),

    // ==========================================
    // 20. MEKANİK GÜÇ (P = F·v) — ANLIK GÜÇ
    // P = F·v anlık gücü verir; ortalama güç (P = W/t) ile karışmaması
    // için ayrı bir büyüklük (instantaneousPower_Pinst) kullanır.
    // ==========================================
    Formula(
      id: 'power_from_force_vel',
      groupName: 'Mekanik Güç (P = F·v)',
      groupNameEn: 'Mechanical Power (P = F·v)',
      description: 'Anlık Güç Hesabı',
      descriptionEn: 'Instantaneous Power Calculation',
      groupNameAr: 'القدرة الميكانيكية (P = F·v)',
      descriptionAr: 'حساب القدرة اللحظية',
      latex: 'P = F \\cdot v',
      targetQuantityId: 'instantaneousPower_Pinst',
      requiredQuantityIds: ['force_F', 'velocity_v'],
      // Kuvvet ile hız aynı yöndeyken geçerlidir; dairesel harekette
      // (merkezcil kuvvet hıza diktir) kullanılmaz
      isValid: (v, userIds) => !userIds.contains('radius_r'),
      calculate: (v) => v['force_F']! * v['velocity_v']!,
    ),
    Formula(
      id: 'force_from_power_vel',
      groupName: 'Mekanik Güç (P = F·v)',
      groupNameEn: 'Mechanical Power (P = F·v)',
      description: 'Kuvvet Hesabı',
      descriptionEn: 'Force Calculation',
      groupNameAr: 'القدرة الميكانيكية (P = F·v)',
      descriptionAr: 'حساب القوة',
      latex: 'F = P / v',
      targetQuantityId: 'force_F',
      requiredQuantityIds: ['instantaneousPower_Pinst', 'velocity_v'],
      // Dairesel harekette merkezcil kuvvet hıza diktir; P=0 kuvveti belirlemez
      isValid: (v, userIds) =>
          v['velocity_v']! != 0 && !userIds.contains('radius_r'),
      calculate: (v) => v['instantaneousPower_Pinst']! / v['velocity_v']!,
    ),
    Formula(
      id: 'vel_from_power_force',
      groupName: 'Mekanik Güç (P = F·v)',
      groupNameEn: 'Mechanical Power (P = F·v)',
      description: 'Hız Hesabı',
      descriptionEn: 'Velocity Calculation',
      groupNameAr: 'القدرة الميكانيكية (P = F·v)',
      descriptionAr: 'حساب السرعة',
      latex: 'v = P / F',
      targetQuantityId: 'velocity_v',
      requiredQuantityIds: ['instantaneousPower_Pinst', 'force_F'],
      // Dairesel harekette P=0 hızı belirlemez (kuvvet hıza diktir)
      isValid: (v, userIds) =>
          v['force_F']! != 0 && !userIds.contains('radius_r'),
      calculate: (v) => v['instantaneousPower_Pinst']! / v['force_F']!,
    ),

    // ==========================================
    // 21. ELEKTRİK ENERJİSİ (E = P·t = V·I·t)
    // ==========================================
    Formula(
      id: 'electric_energy_from_Pt',
      groupName: 'Elektrik Enerjisi',
      groupNameEn: 'Electric Energy',
      description: 'Enerji Hesabı',
      descriptionEn: 'Energy Calculation',
      groupNameAr: 'الطاقة الكهربائية',
      descriptionAr: 'حساب الطاقة',
      latex: 'E = P \\cdot t',
      targetQuantityId: 'electricEnergy_E',
      requiredQuantityIds: ['power_P', 'time_t'],
      calculate: (v) => v['power_P']! * v['time_t']!,
    ),
    Formula(
      id: 'electric_power_from_Et',
      groupName: 'Elektrik Enerjisi',
      groupNameEn: 'Electric Energy',
      description: 'Güç Hesabı',
      descriptionEn: 'Power Calculation',
      groupNameAr: 'الطاقة الكهربائية',
      descriptionAr: 'حساب القدرة',
      latex: 'P = E / t',
      targetQuantityId: 'power_P',
      requiredQuantityIds: ['electricEnergy_E', 'time_t'],
      isValid: (v, userIds) => v['time_t']! != 0,
      calculate: (v) => v['electricEnergy_E']! / v['time_t']!,
    ),
    Formula(
      id: 'electric_time_from_EP',
      groupName: 'Elektrik Enerjisi',
      groupNameEn: 'Electric Energy',
      description: 'Zaman Hesabı',
      descriptionEn: 'Time Calculation',
      groupNameAr: 'الطاقة الكهربائية',
      descriptionAr: 'حساب الزمن',
      latex: 't = E / P',
      targetQuantityId: 'time_t',
      requiredQuantityIds: ['electricEnergy_E', 'power_P'],
      isValid: (v, userIds) => v['power_P']! != 0,
      calculate: (v) => v['electricEnergy_E']! / v['power_P']!,
    ),
    Formula(
      id: 'electric_energy_from_VIt',
      groupName: 'Elektrik Enerjisi',
      groupNameEn: 'Electric Energy',
      description: 'Enerji Hesabı (V·I·t)',
      descriptionEn: 'Energy Calculation (V·I·t)',
      groupNameAr: 'الطاقة الكهربائية',
      descriptionAr: 'حساب الطاقة (V·I·t)',
      latex: 'E = V \\cdot I \\cdot t',
      targetQuantityId: 'electricEnergy_E',
      requiredQuantityIds: ['voltage_V', 'current_I', 'time_t'],
      calculate: (v) => v['voltage_V']! * v['current_I']! * v['time_t']!,
    ),

    // ==========================================
    // 22. ELEKTRİKSEL GÜÇ ALTERNATİFLERİ (P = I²·R, P = V²/R)
    // ==========================================
    Formula(
      id: 'electric_power_from_I2R',
      groupName: 'Elektriksel Güç',
      description: 'Güç Hesabı (I²·R)',
      descriptionEn: 'Power Calculation (I²·R)',
      groupNameAr: 'القدرة الكهربائية',
      descriptionAr: 'حساب القدرة (I²·R)',
      latex: 'P = I^2 \\cdot R',
      targetQuantityId: 'power_P',
      requiredQuantityIds: ['current_I', 'resistance_R'],
      calculate: (v) => math.pow(v['current_I']!, 2) * v['resistance_R']!,
    ),
    Formula(
      id: 'electric_current_from_PR',
      groupName: 'Elektriksel Güç',
      description: 'Akım Hesabı (P/R)',
      descriptionEn: 'Current Calculation (P/R)',
      groupNameAr: 'القدرة الكهربائية',
      descriptionAr: 'حساب التيار (P/R)',
      latex: 'I = \\sqrt{P / R}',
      targetQuantityId: 'current_I',
      requiredQuantityIds: ['power_P', 'resistance_R'],
      isValid: (v, userIds) =>
          v['resistance_R']! != 0 &&
          (v['power_P']! / v['resistance_R']!) >= 0,
      calculate: (v) => math.sqrt(v['power_P']! / v['resistance_R']!),
    ),
    Formula(
      id: 'electric_resistance_from_PI',
      groupName: 'Elektriksel Güç',
      description: 'Direnç Hesabı (P/I²)',
      descriptionEn: 'Resistance Calculation (P/I²)',
      groupNameAr: 'القدرة الكهربائية',
      descriptionAr: 'حساب المقاومة (P/I²)',
      latex: 'R = P / I^2',
      targetQuantityId: 'resistance_R',
      requiredQuantityIds: ['power_P', 'current_I'],
      isValid: (v, userIds) => v['current_I']! != 0,
      calculate: (v) => v['power_P']! / math.pow(v['current_I']!, 2),
    ),
    Formula(
      id: 'electric_power_from_V2R',
      groupName: 'Elektriksel Güç',
      description: 'Güç Hesabı (V²/R)',
      descriptionEn: 'Power Calculation (V²/R)',
      groupNameAr: 'القدرة الكهربائية',
      descriptionAr: 'حساب القدرة (V²/R)',
      latex: 'P = V^2 / R',
      targetQuantityId: 'power_P',
      requiredQuantityIds: ['voltage_V', 'resistance_R'],
      isValid: (v, userIds) => v['resistance_R']! != 0,
      calculate: (v) => math.pow(v['voltage_V']!, 2) / v['resistance_R']!,
    ),
    Formula(
      id: 'electric_voltage_from_PR',
      groupName: 'Elektriksel Güç',
      description: 'Gerilim Hesabı (P·R)',
      descriptionEn: 'Voltage Calculation (P·R)',
      groupNameAr: 'القدرة الكهربائية',
      descriptionAr: 'حساب فرق الجهد (P·R)',
      latex: 'V = \\sqrt{P \\cdot R}',
      targetQuantityId: 'voltage_V',
      requiredQuantityIds: ['power_P', 'resistance_R'],
      isValid: (v, userIds) => (v['power_P']! * v['resistance_R']!) >= 0,
      calculate: (v) => math.sqrt(v['power_P']! * v['resistance_R']!),
    ),
    Formula(
      id: 'electric_resistance_from_VP',
      groupName: 'Elektriksel Güç',
      description: 'Direnç Hesabı (V²/P)',
      descriptionEn: 'Resistance Calculation (V²/P)',
      groupNameAr: 'القدرة الكهربائية',
      descriptionAr: 'حساب المقاومة (V²/P)',
      latex: 'R = V^2 / P',
      targetQuantityId: 'resistance_R',
      requiredQuantityIds: ['voltage_V', 'power_P'],
      isValid: (v, userIds) => v['power_P']! != 0,
      calculate: (v) => math.pow(v['voltage_V']!, 2) / v['power_P']!,
    ),

    // ==========================================
    // 23. KONDANSATÖR (C = q/V, E = ½·C·V²)
    // ==========================================
    Formula(
      id: 'capacitance_from_qV',
      groupName: 'Kondansatör (Sığa)',
      groupNameEn: 'Capacitor',
      description: 'Sığa Hesabı',
      descriptionEn: 'Capacitance Calculation',
      groupNameAr: 'المكثف (السعة)',
      descriptionAr: 'حساب السعة',
      latex: 'C = q / V',
      targetQuantityId: 'capacitance_C',
      requiredQuantityIds: ['charge_q', 'voltage_V'],
      isValid: (v, userIds) => v['voltage_V']! != 0,
      calculate: (v) => v['charge_q']! / v['voltage_V']!,
    ),
    Formula(
      id: 'charge_from_CV',
      groupName: 'Kondansatör (Sığa)',
      groupNameEn: 'Capacitor',
      description: 'Yük Hesabı',
      descriptionEn: 'Charge Calculation',
      groupNameAr: 'المكثف (السعة)',
      descriptionAr: 'حساب الشحنة',
      latex: 'q = C \\cdot V',
      targetQuantityId: 'charge_q',
      requiredQuantityIds: ['capacitance_C', 'voltage_V'],
      calculate: (v) => v['capacitance_C']! * v['voltage_V']!,
    ),
    Formula(
      id: 'voltage_from_qC',
      groupName: 'Kondansatör (Sığa)',
      groupNameEn: 'Capacitor',
      description: 'Gerilim Hesabı',
      descriptionEn: 'Voltage Calculation',
      groupNameAr: 'المكثف (السعة)',
      descriptionAr: 'حساب فرق الجهد',
      latex: 'V = q / C',
      targetQuantityId: 'voltage_V',
      requiredQuantityIds: ['charge_q', 'capacitance_C'],
      isValid: (v, userIds) => v['capacitance_C']! != 0,
      calculate: (v) => v['charge_q']! / v['capacitance_C']!,
    ),
    Formula(
      id: 'capacitor_energy',
      groupName: 'Kondansatör (Sığa)',
      groupNameEn: 'Capacitor',
      description: 'Depolanan Enerji Hesabı',
      descriptionEn: 'Stored Energy Calculation',
      groupNameAr: 'المكثف (السعة)',
      descriptionAr: 'حساب الطاقة المخزّنة',
      latex: 'E = \\frac{1}{2} C V^2',
      targetQuantityId: 'electricEnergy_E',
      requiredQuantityIds: ['capacitance_C', 'voltage_V'],
      calculate: (v) =>
          0.5 * v['capacitance_C']! * math.pow(v['voltage_V']!, 2),
    ),
    Formula(
      id: 'capacitance_from_EV',
      groupName: 'Kondansatör (Sığa)',
      groupNameEn: 'Capacitor',
      description: 'Sığa Hesabı (Enerjiden)',
      descriptionEn: 'Capacitance from Energy',
      groupNameAr: 'المكثف (السعة)',
      descriptionAr: 'حساب السعة (من الطاقة)',
      latex: 'C = \\frac{2E}{V^2}',
      targetQuantityId: 'capacitance_C',
      requiredQuantityIds: ['electricEnergy_E', 'voltage_V'],
      isValid: (v, userIds) => v['voltage_V']! != 0,
      calculate: (v) =>
          2 * v['electricEnergy_E']! / math.pow(v['voltage_V']!, 2),
    ),
    Formula(
      id: 'voltage_from_EC',
      groupName: 'Kondansatör (Sığa)',
      groupNameEn: 'Capacitor',
      description: 'Gerilim Hesabı (Enerjiden)',
      descriptionEn: 'Voltage from Energy',
      groupNameAr: 'المكثف (السعة)',
      descriptionAr: 'حساب فرق الجهد (من الطاقة)',
      latex: 'V = \\sqrt{\\frac{2E}{C}}',
      targetQuantityId: 'voltage_V',
      requiredQuantityIds: ['electricEnergy_E', 'capacitance_C'],
      isValid: (v, userIds) =>
          v['capacitance_C']! != 0 &&
          (2 * v['electricEnergy_E']! / v['capacitance_C']!) >= 0,
      calculate: (v) =>
          math.sqrt(2 * v['electricEnergy_E']! / v['capacitance_C']!),
    ),

    // ==========================================
    // 24. ELEKTRİK ALAN (E = F/q = V/d)
    // ==========================================
    Formula(
      id: 'efield_from_Fq',
      groupName: 'Elektrik Alan',
      groupNameEn: 'Electric Field',
      description: 'Elektrik Alan Hesabı',
      descriptionEn: 'Electric Field Calculation',
      groupNameAr: 'المجال الكهربائي',
      descriptionAr: 'حساب المجال الكهربائي',
      latex: 'E = F / q',
      targetQuantityId: 'electricField_E',
      requiredQuantityIds: ['force_F', 'charge_q'],
      isValid: (v, userIds) => v['charge_q']! != 0,
      calculate: (v) => v['force_F']! / v['charge_q']!,
    ),
    Formula(
      id: 'force_from_Eq',
      groupName: 'Elektrik Alan',
      groupNameEn: 'Electric Field',
      description: 'Kuvvet Hesabı',
      descriptionEn: 'Force Calculation',
      groupNameAr: 'المجال الكهربائي',
      descriptionAr: 'حساب القوة',
      latex: 'F = E \\cdot q',
      targetQuantityId: 'force_F',
      requiredQuantityIds: ['electricField_E', 'charge_q'],
      calculate: (v) => v['electricField_E']! * v['charge_q']!,
    ),
    Formula(
      id: 'charge_from_FE',
      groupName: 'Elektrik Alan',
      groupNameEn: 'Electric Field',
      description: 'Yük Hesabı',
      descriptionEn: 'Charge Calculation',
      groupNameAr: 'المجال الكهربائي',
      descriptionAr: 'حساب الشحنة',
      latex: 'q = F / E',
      targetQuantityId: 'charge_q',
      requiredQuantityIds: ['force_F', 'electricField_E'],
      isValid: (v, userIds) => v['electricField_E']! != 0,
      calculate: (v) => v['force_F']! / v['electricField_E']!,
    ),
    Formula(
      id: 'efield_from_Vd',
      groupName: 'Elektrik Alan',
      groupNameEn: 'Electric Field',
      description: 'Elektrik Alan Hesabı (V/d)',
      descriptionEn: 'Electric Field (V/d)',
      groupNameAr: 'المجال الكهربائي',
      descriptionAr: 'حساب المجال الكهربائي (V/d)',
      latex: 'E = V / d',
      targetQuantityId: 'electricField_E',
      requiredQuantityIds: ['voltage_V', 'plateDistance_d'],
      isValid: (v, userIds) => v['plateDistance_d']! != 0,
      calculate: (v) => v['voltage_V']! / v['plateDistance_d']!,
    ),

    // ==========================================
    // 25. COULOMB YASASI (F = k·q·Q/r²)
    // ==========================================
    Formula(
      id: 'coulomb_force',
      groupName: 'Coulomb Yasası',
      groupNameEn: 'Coulomb\'s Law',
      description: 'Elektriksel Kuvvet Hesabı',
      descriptionEn: 'Electric Force Calculation',
      groupNameAr: 'قانون كولوم',
      descriptionAr: 'حساب القوة الكهربائية',
      latex: 'F = k_e \\frac{q \\cdot Q}{r^2}',
      targetQuantityId: 'force_F',
      requiredQuantityIds: ['charge_q', 'secondCharge_Q2', 'chargeDistance_r'],
      isValid: (v, userIds) => v['chargeDistance_r']! != 0,
      calculate: (v) =>
          8.9875517923e9 *
          v['charge_q']! *
          v['secondCharge_Q2']! /
          math.pow(v['chargeDistance_r']!, 2),
    ),
    Formula(
      id: 'coulomb_charge2',
      groupName: 'Coulomb Yasası',
      groupNameEn: 'Coulomb\'s Law',
      description: 'İkinci Yük Hesabı',
      descriptionEn: 'Second Charge Calculation',
      groupNameAr: 'قانون كولوم',
      descriptionAr: 'حساب الشحنة الثانية',
      latex: 'Q = \\frac{F r^2}{k_e \\cdot q}',
      targetQuantityId: 'secondCharge_Q2',
      requiredQuantityIds: ['force_F', 'chargeDistance_r', 'charge_q'],
      isValid: (v, userIds) => v['charge_q']! != 0,
      calculate: (v) =>
          v['force_F']! *
          math.pow(v['chargeDistance_r']!, 2) /
          (8.9875517923e9 * v['charge_q']!),
    ),
    Formula(
      id: 'coulomb_radius',
      groupName: 'Coulomb Yasası',
      groupNameEn: 'Coulomb\'s Law',
      description: 'Uzaklık Hesabı',
      descriptionEn: 'Distance Calculation',
      groupNameAr: 'قانون كولوم',
      descriptionAr: 'حساب المسافة بين الجسمين',
      latex: 'r = \\sqrt{\\frac{k_e \\cdot q \\cdot Q}{F}}',
      targetQuantityId: 'chargeDistance_r',
      requiredQuantityIds: ['charge_q', 'secondCharge_Q2', 'force_F'],
      isValid: (v, userIds) =>
          v['force_F']! != 0 &&
          (8.9875517923e9 *
                  v['charge_q']! *
                  v['secondCharge_Q2']! /
                  v['force_F']!) >=
              0,
      calculate: (v) => math.sqrt(8.9875517923e9 *
          v['charge_q']! *
          v['secondCharge_Q2']! /
          v['force_F']!),
    ),

    // ==========================================
    // 26. MANYETİK KUVVET (F = B·I·L, F = q·v·B)
    // ==========================================
    Formula(
      id: 'magnetic_force_wire',
      groupName: 'Manyetik Kuvvet',
      groupNameEn: 'Magnetic Force',
      description: 'İletkendeki Kuvvet Hesabı',
      descriptionEn: 'Force on Conductor Calculation',
      groupNameAr: 'القوة المغناطيسية',
      descriptionAr: 'حساب القوة المؤثرة في الموصل',
      latex: 'F = B \\cdot I \\cdot L',
      targetQuantityId: 'force_F',
      requiredQuantityIds: ['magneticField_B', 'current_I', 'conductorLength_L'],
      calculate: (v) =>
          v['magneticField_B']! * v['current_I']! * v['conductorLength_L']!,
    ),
    Formula(
      id: 'magnetic_field_from_FId',
      groupName: 'Manyetik Kuvvet',
      groupNameEn: 'Magnetic Force',
      description: 'Manyetik Alan Hesabı',
      descriptionEn: 'Magnetic Field Calculation',
      groupNameAr: 'القوة المغناطيسية',
      descriptionAr: 'حساب المجال المغناطيسي',
      latex: 'B = F / (I \\cdot L)',
      targetQuantityId: 'magneticField_B',
      requiredQuantityIds: ['force_F', 'current_I', 'conductorLength_L'],
      isValid: (v, userIds) => (v['current_I']! * v['conductorLength_L']!) != 0,
      calculate: (v) => v['force_F']! / (v['current_I']! * v['conductorLength_L']!),
    ),
    Formula(
      id: 'current_from_FBd',
      groupName: 'Manyetik Kuvvet',
      groupNameEn: 'Magnetic Force',
      description: 'Akım Hesabı',
      descriptionEn: 'Current Calculation',
      groupNameAr: 'القوة المغناطيسية',
      descriptionAr: 'حساب التيار',
      latex: 'I = F / (B \\cdot L)',
      targetQuantityId: 'current_I',
      requiredQuantityIds: ['force_F', 'magneticField_B', 'conductorLength_L'],
      isValid: (v, userIds) => (v['magneticField_B']! * v['conductorLength_L']!) != 0,
      calculate: (v) =>
          v['force_F']! / (v['magneticField_B']! * v['conductorLength_L']!),
    ),
    Formula(
      id: 'dist_from_FBI',
      groupName: 'Manyetik Kuvvet',
      groupNameEn: 'Magnetic Force',
      description: 'İletken Uzunluğu Hesabı',
      descriptionEn: 'Conductor Length Calculation',
      groupNameAr: 'القوة المغناطيسية',
      descriptionAr: 'حساب طول الموصل',
      latex: 'L = F / (B \\cdot I)',
      targetQuantityId: 'conductorLength_L',
      requiredQuantityIds: ['force_F', 'magneticField_B', 'current_I'],
      isValid: (v, userIds) => (v['magneticField_B']! * v['current_I']!) != 0,
      calculate: (v) =>
          v['force_F']! / (v['magneticField_B']! * v['current_I']!),
    ),
    Formula(
      id: 'magnetic_force_charge',
      groupName: 'Manyetik Kuvvet (Yüklü Parçacık)',
      groupNameEn: 'Magnetic Force (Charged Particle)',
      description: 'Parçacıktaki Kuvvet Hesabı',
      descriptionEn: 'Force on Particle Calculation',
      groupNameAr: 'القوة المغناطيسية (جسيم مشحون)',
      descriptionAr: 'حساب القوة المؤثرة في الجسيم',
      latex: 'F = q \\cdot v \\cdot B',
      targetQuantityId: 'force_F',
      requiredQuantityIds: ['charge_q', 'velocity_v', 'magneticField_B'],
      calculate: (v) =>
          v['charge_q']! * v['velocity_v']! * v['magneticField_B']!,
    ),
    Formula(
      id: 'vel_from_FqB',
      groupName: 'Manyetik Kuvvet (Yüklü Parçacık)',
      groupNameEn: 'Magnetic Force (Charged Particle)',
      description: 'Hız Hesabı',
      descriptionEn: 'Velocity Calculation',
      groupNameAr: 'القوة المغناطيسية (جسيم مشحون)',
      descriptionAr: 'حساب السرعة',
      latex: 'v = F / (q \\cdot B)',
      targetQuantityId: 'velocity_v',
      requiredQuantityIds: ['force_F', 'charge_q', 'magneticField_B'],
      isValid: (v, userIds) => (v['charge_q']! * v['magneticField_B']!) != 0,
      calculate: (v) =>
          v['force_F']! / (v['charge_q']! * v['magneticField_B']!),
    ),
    Formula(
      id: 'magnetic_field_from_Fqv',
      groupName: 'Manyetik Kuvvet (Yüklü Parçacık)',
      groupNameEn: 'Magnetic Force (Charged Particle)',
      description: 'Manyetik Alan Hesabı',
      descriptionEn: 'Magnetic Field Calculation',
      groupNameAr: 'القوة المغناطيسية (جسيم مشحون)',
      descriptionAr: 'حساب المجال المغناطيسي',
      latex: 'B = F / (q \\cdot v)',
      targetQuantityId: 'magneticField_B',
      requiredQuantityIds: ['force_F', 'charge_q', 'velocity_v'],
      isValid: (v, userIds) => (v['charge_q']! * v['velocity_v']!) != 0,
      calculate: (v) =>
          v['force_F']! / (v['charge_q']! * v['velocity_v']!),
    ),
    Formula(
      id: 'charge_from_FvB',
      groupName: 'Manyetik Kuvvet (Yüklü Parçacık)',
      groupNameEn: 'Magnetic Force (Charged Particle)',
      description: 'Yük Hesabı',
      descriptionEn: 'Charge Calculation',
      groupNameAr: 'القوة المغناطيسية (جسيم مشحون)',
      descriptionAr: 'حساب الشحنة',
      latex: 'q = F / (v \\cdot B)',
      targetQuantityId: 'charge_q',
      requiredQuantityIds: ['force_F', 'velocity_v', 'magneticField_B'],
      isValid: (v, userIds) => (v['velocity_v']! * v['magneticField_B']!) != 0,
      calculate: (v) =>
          v['force_F']! / (v['velocity_v']! * v['magneticField_B']!),
    ),

    // ==========================================
    // 27. ÖZDİRENÇ (R = ρ·L/A)
    // ==========================================
    Formula(
      id: 'resistance_from_rhoLA',
      groupName: 'Özdirenç',
      groupNameEn: 'Resistivity',
      description: 'Direnç Hesabı',
      descriptionEn: 'Resistance Calculation',
      groupNameAr: 'المقاومية',
      descriptionAr: 'حساب المقاومة',
      latex: 'R = \\rho \\frac{L}{A}',
      targetQuantityId: 'resistance_R',
      requiredQuantityIds: ['resistivity_rho_e', 'conductorLength_L', 'area_A'],
      isValid: (v, userIds) => v['area_A']! != 0,
      calculate: (v) =>
          v['resistivity_rho_e']! * v['conductorLength_L']! / v['area_A']!,
    ),
    Formula(
      id: 'resistivity_from_RAL',
      groupName: 'Özdirenç',
      groupNameEn: 'Resistivity',
      description: 'Özdirenç Hesabı',
      descriptionEn: 'Resistivity Calculation',
      groupNameAr: 'المقاومية',
      descriptionAr: 'حساب المقاومية',
      latex: '\\rho = \\frac{R \\cdot A}{L}',
      targetQuantityId: 'resistivity_rho_e',
      requiredQuantityIds: ['resistance_R', 'area_A', 'conductorLength_L'],
      isValid: (v, userIds) => v['conductorLength_L']! != 0,
      calculate: (v) =>
          v['resistance_R']! * v['area_A']! / v['conductorLength_L']!,
    ),
    Formula(
      id: 'dist_from_RA_rho',
      groupName: 'Özdirenç',
      groupNameEn: 'Resistivity',
      description: 'Uzunluk Hesabı',
      descriptionEn: 'Length Calculation',
      groupNameAr: 'المقاومية',
      descriptionAr: 'حساب الطول',
      latex: 'L = \\frac{R \\cdot A}{\\rho}',
      targetQuantityId: 'conductorLength_L',
      requiredQuantityIds: ['resistance_R', 'area_A', 'resistivity_rho_e'],
      isValid: (v, userIds) => v['resistivity_rho_e']! != 0,
      calculate: (v) =>
          v['resistance_R']! * v['area_A']! / v['resistivity_rho_e']!,
    ),
    Formula(
      id: 'area_from_rhoLR',
      groupName: 'Özdirenç',
      groupNameEn: 'Resistivity',
      description: 'Kesit Alanı Hesabı',
      descriptionEn: 'Cross-section Area Calculation',
      groupNameAr: 'المقاومية',
      descriptionAr: 'حساب مساحة المقطع',
      latex: 'A = \\frac{\\rho \\cdot L}{R}',
      targetQuantityId: 'area_A',
      requiredQuantityIds: ['resistivity_rho_e', 'conductorLength_L', 'resistance_R'],
      isValid: (v, userIds) => v['resistance_R']! != 0,
      calculate: (v) =>
          v['resistivity_rho_e']! * v['conductorLength_L']! / v['resistance_R']!,
    ),

    // ==========================================
    // 28. ÖZGÜL ISI (Q = m·c·ΔT)
    // ==========================================
    Formula(
      id: 'heat_from_mcdT',
      groupName: 'Özgül Isı',
      groupNameEn: 'Specific Heat',
      description: 'Isı Hesabı',
      descriptionEn: 'Heat Calculation',
      groupNameAr: 'الحرارة النوعية',
      descriptionAr: 'حساب كمية الحرارة',
      latex: 'Q = m \\cdot c \\cdot \\Delta T',
      targetQuantityId: 'heat_Q',
      requiredQuantityIds: ['mass_m', 'specificHeat_c', 'tempChange_dT'],
      calculate: (v) =>
          v['mass_m']! * v['specificHeat_c']! * v['tempChange_dT']!,
    ),
    Formula(
      id: 'mass_from_QcdT',
      groupName: 'Özgül Isı',
      groupNameEn: 'Specific Heat',
      description: 'Kütle Hesabı',
      descriptionEn: 'Mass Calculation',
      groupNameAr: 'الحرارة النوعية',
      descriptionAr: 'حساب الكتلة',
      latex: 'm = Q / (c \\cdot \\Delta T)',
      targetQuantityId: 'mass_m',
      requiredQuantityIds: ['heat_Q', 'specificHeat_c', 'tempChange_dT'],
      isValid: (v, userIds) => (v['specificHeat_c']! * v['tempChange_dT']!) != 0,
      calculate: (v) =>
          v['heat_Q']! / (v['specificHeat_c']! * v['tempChange_dT']!),
    ),
    Formula(
      id: 'specific_heat_from_QmdT',
      groupName: 'Özgül Isı',
      groupNameEn: 'Specific Heat',
      description: 'Özgül Isı Hesabı',
      descriptionEn: 'Specific Heat Calculation',
      groupNameAr: 'الحرارة النوعية',
      descriptionAr: 'حساب الحرارة النوعية',
      latex: 'c = Q / (m \\cdot \\Delta T)',
      targetQuantityId: 'specificHeat_c',
      requiredQuantityIds: ['heat_Q', 'mass_m', 'tempChange_dT'],
      isValid: (v, userIds) => (v['mass_m']! * v['tempChange_dT']!) != 0,
      calculate: (v) =>
          v['heat_Q']! / (v['mass_m']! * v['tempChange_dT']!),
    ),
    Formula(
      id: 'temp_change_from_Qmc',
      groupName: 'Özgül Isı',
      groupNameEn: 'Specific Heat',
      description: 'Sıcaklık Değişimi Hesabı',
      descriptionEn: 'Temperature Change Calculation',
      groupNameAr: 'الحرارة النوعية',
      descriptionAr: 'حساب التغير في درجة الحرارة',
      latex: '\\Delta T = Q / (m \\cdot c)',
      targetQuantityId: 'tempChange_dT',
      requiredQuantityIds: ['heat_Q', 'mass_m', 'specificHeat_c'],
      isValid: (v, userIds) => (v['mass_m']! * v['specificHeat_c']!) != 0,
      calculate: (v) =>
          v['heat_Q']! / (v['mass_m']! * v['specificHeat_c']!),
    ),

    // ==========================================
    // 29. GİZLİ ISI (Q = m·L)
    // ==========================================
    Formula(
      id: 'heat_from_mL',
      groupName: 'Gizli Isı (Hal Değişimi)',
      groupNameEn: 'Latent Heat (Phase Change)',
      description: 'Isı Hesabı',
      descriptionEn: 'Heat Calculation',
      groupNameAr: 'الحرارة الكامنة (تغيّر الحالة)',
      descriptionAr: 'حساب كمية الحرارة',
      latex: 'Q = m \\cdot L',
      targetQuantityId: 'heat_Q',
      requiredQuantityIds: ['mass_m', 'latentHeat_L'],
      calculate: (v) => v['mass_m']! * v['latentHeat_L']!,
    ),
    Formula(
      id: 'mass_from_QL',
      groupName: 'Gizli Isı (Hal Değişimi)',
      groupNameEn: 'Latent Heat (Phase Change)',
      description: 'Kütle Hesabı',
      descriptionEn: 'Mass Calculation',
      groupNameAr: 'الحرارة الكامنة (تغيّر الحالة)',
      descriptionAr: 'حساب الكتلة',
      latex: 'm = Q / L',
      targetQuantityId: 'mass_m',
      requiredQuantityIds: ['heat_Q', 'latentHeat_L'],
      isValid: (v, userIds) => v['latentHeat_L']! != 0,
      calculate: (v) => v['heat_Q']! / v['latentHeat_L']!,
    ),
    Formula(
      id: 'latent_heat_from_Qm',
      groupName: 'Gizli Isı (Hal Değişimi)',
      groupNameEn: 'Latent Heat (Phase Change)',
      description: 'Gizli Isı Hesabı',
      descriptionEn: 'Latent Heat Calculation',
      groupNameAr: 'الحرارة الكامنة (تغيّر الحالة)',
      descriptionAr: 'حساب الحرارة الكامنة',
      latex: 'L = Q / m',
      targetQuantityId: 'latentHeat_L',
      requiredQuantityIds: ['heat_Q', 'mass_m'],
      isValid: (v, userIds) => v['mass_m']! != 0,
      calculate: (v) => v['heat_Q']! / v['mass_m']!,
    ),

    // ==========================================
    // 30. İDEAL GAZ YASASI (P·V = n·R·T)
    // ==========================================
    Formula(
      id: 'gas_pressure',
      groupName: 'İdeal Gaz Yasası',
      groupNameEn: 'Ideal Gas Law',
      description: 'Basınç Hesabı',
      descriptionEn: 'Pressure Calculation',
      groupNameAr: 'قانون الغاز المثالي',
      descriptionAr: 'حساب الضغط',
      latex: 'P = \\frac{n \\cdot R \\cdot T}{V}',
      targetQuantityId: 'pressure_P',
      requiredQuantityIds: ['moles_n', 'temperature_T', 'volume_V'],
      isValid: (v, userIds) => v['volume_V']! != 0,
      calculate: (v) =>
          v['moles_n']! * 8.314462618 * v['temperature_T']! / v['volume_V']!,
    ),
    Formula(
      id: 'gas_volume',
      groupName: 'İdeal Gaz Yasası',
      groupNameEn: 'Ideal Gas Law',
      description: 'Hacim Hesabı',
      descriptionEn: 'Volume Calculation',
      groupNameAr: 'قانون الغاز المثالي',
      descriptionAr: 'حساب الحجم',
      latex: 'V = \\frac{n \\cdot R \\cdot T}{P}',
      targetQuantityId: 'volume_V',
      requiredQuantityIds: ['moles_n', 'temperature_T', 'pressure_P'],
      isValid: (v, userIds) => v['pressure_P']! != 0,
      calculate: (v) =>
          v['moles_n']! * 8.314462618 * v['temperature_T']! / v['pressure_P']!,
    ),
    Formula(
      id: 'gas_moles',
      groupName: 'İdeal Gaz Yasası',
      groupNameEn: 'Ideal Gas Law',
      description: 'Mol Hesabı',
      descriptionEn: 'Moles Calculation',
      groupNameAr: 'قانون الغاز المثالي',
      descriptionAr: 'حساب عدد المولات',
      latex: 'n = \\frac{P \\cdot V}{R \\cdot T}',
      targetQuantityId: 'moles_n',
      requiredQuantityIds: ['pressure_P', 'volume_V', 'temperature_T'],
      isValid: (v, userIds) => v['temperature_T']! != 0,
      calculate: (v) =>
          v['pressure_P']! * v['volume_V']! / (8.314462618 * v['temperature_T']!),
    ),
    Formula(
      id: 'gas_temperature',
      groupName: 'İdeal Gaz Yasası',
      groupNameEn: 'Ideal Gas Law',
      description: 'Sıcaklık Hesabı',
      descriptionEn: 'Temperature Calculation',
      groupNameAr: 'قانون الغاز المثالي',
      descriptionAr: 'حساب درجة الحرارة',
      latex: 'T = \\frac{P \\cdot V}{n \\cdot R}',
      targetQuantityId: 'temperature_T',
      requiredQuantityIds: ['pressure_P', 'volume_V', 'moles_n'],
      isValid: (v, userIds) => v['moles_n']! != 0,
      calculate: (v) =>
          v['pressure_P']! * v['volume_V']! / (v['moles_n']! * 8.314462618),
    ),

    // ==========================================
    // 31. ISIL VERİM (η = W/Q)
    // ==========================================
    Formula(
      id: 'efficiency_from_WQ',
      groupName: 'Isıl Verim',
      groupNameEn: 'Thermal Efficiency',
      description: 'Verim Hesabı',
      descriptionEn: 'Efficiency Calculation',
      groupNameAr: 'الكفاءة الحرارية',
      descriptionAr: 'حساب الكفاءة',
      latex: '\\eta = W / Q',
      targetQuantityId: 'efficiency_eta',
      requiredQuantityIds: ['work_W', 'heat_Q'],
      isValid: (v, userIds) => v['heat_Q']! != 0,
      calculate: (v) => v['work_W']! / v['heat_Q']!,
    ),
    Formula(
      id: 'work_from_etaQ',
      groupName: 'Isıl Verim',
      groupNameEn: 'Thermal Efficiency',
      description: 'İş Hesabı',
      descriptionEn: 'Work Calculation',
      groupNameAr: 'الكفاءة الحرارية',
      descriptionAr: 'حساب الشغل',
      latex: 'W = \\eta \\cdot Q',
      targetQuantityId: 'work_W',
      requiredQuantityIds: ['efficiency_eta', 'heat_Q'],
      calculate: (v) => v['efficiency_eta']! * v['heat_Q']!,
    ),
    Formula(
      id: 'heat_from_Weta',
      groupName: 'Isıl Verim',
      groupNameEn: 'Thermal Efficiency',
      description: 'Isı Hesabı',
      descriptionEn: 'Heat Calculation',
      groupNameAr: 'الكفاءة الحرارية',
      descriptionAr: 'حساب كمية الحرارة',
      latex: 'Q = W / \\eta',
      targetQuantityId: 'heat_Q',
      requiredQuantityIds: ['work_W', 'efficiency_eta'],
      isValid: (v, userIds) => v['efficiency_eta']! != 0,
      calculate: (v) => v['work_W']! / v['efficiency_eta']!,
    ),

    // ==========================================
    // 32. DALGA HAREKETİ (v = λ·f)
    // Mekanik hızla (velocity_v) karışmaması için özel bir
    // dalga hızı büyüklüğü (waveSpeed_v) kullanır.
    // ==========================================
    Formula(
      id: 'wave_speed',
      groupName: 'Dalga Hareketi',
      groupNameEn: 'Wave Motion',
      description: 'Dalga Hızı Hesabı',
      descriptionEn: 'Wave Speed Calculation',
      groupNameAr: 'الحركة الموجية',
      descriptionAr: 'حساب سرعة الموجة',
      latex: 'v = \\lambda \\cdot f',
      targetQuantityId: 'waveSpeed_v',
      requiredQuantityIds: ['wavelength_lambda', 'frequency_f'],
      calculate: (v) => v['wavelength_lambda']! * v['frequency_f']!,
    ),
    Formula(
      id: 'wavelength_from_vf',
      groupName: 'Dalga Hareketi',
      groupNameEn: 'Wave Motion',
      description: 'Dalga Boyu Hesabı',
      descriptionEn: 'Wavelength Calculation',
      groupNameAr: 'الحركة الموجية',
      descriptionAr: 'حساب الطول الموجي',
      latex: '\\lambda = v / f',
      targetQuantityId: 'wavelength_lambda',
      requiredQuantityIds: ['waveSpeed_v', 'frequency_f'],
      isValid: (v, userIds) => v['frequency_f']! != 0,
      calculate: (v) => v['waveSpeed_v']! / v['frequency_f']!,
    ),
    Formula(
      id: 'frequency_from_vlambda',
      groupName: 'Dalga Hareketi',
      groupNameEn: 'Wave Motion',
      description: 'Frekans Hesabı',
      descriptionEn: 'Frequency Calculation',
      groupNameAr: 'الحركة الموجية',
      descriptionAr: 'حساب التردد',
      latex: 'f = v / \\lambda',
      targetQuantityId: 'frequency_f',
      requiredQuantityIds: ['waveSpeed_v', 'wavelength_lambda'],
      isValid: (v, userIds) => v['wavelength_lambda']! != 0,
      calculate: (v) => v['waveSpeed_v']! / v['wavelength_lambda']!,
    ),

    // ==========================================
    // 33. FREKANS & PERİYOT (f = 1/T)
    // ==========================================
    Formula(
      id: 'frequency_from_period',
      groupName: 'Frekans & Periyot',
      groupNameEn: 'Frequency & Period',
      description: 'Frekans Hesabı',
      descriptionEn: 'Frequency Calculation',
      groupNameAr: 'التردد والزمن الدوري',
      descriptionAr: 'حساب التردد',
      latex: 'f = 1 / T',
      targetQuantityId: 'frequency_f',
      requiredQuantityIds: ['period_T'],
      isValid: (v, userIds) => v['period_T']! != 0,
      calculate: (v) => 1.0 / v['period_T']!,
    ),
    Formula(
      id: 'period_from_frequency',
      groupName: 'Frekans & Periyot',
      groupNameEn: 'Frequency & Period',
      description: 'Periyot Hesabı',
      descriptionEn: 'Period Calculation',
      groupNameAr: 'التردد والزمن الدوري',
      descriptionAr: 'حساب الزمن الدوري',
      latex: 'T = 1 / f',
      targetQuantityId: 'period_T',
      requiredQuantityIds: ['frequency_f'],
      isValid: (v, userIds) => v['frequency_f']! != 0,
      calculate: (v) => 1.0 / v['frequency_f']!,
    ),

    // ==========================================
    // 34. IŞIĞIN KIRILMASI (n = c₀/v)
    // Mekanik hızla karışmaması için ortamdaki ışık hızı özel bir
    // büyüklüktür (lightSpeed_v); herhangi bir mekanik hız girilmesi
    // kırılma indisi türetmez.
    // ==========================================
    Formula(
      id: 'refractive_index_from_cv',
      groupName: 'Işığın Kırılması',
      groupNameEn: 'Refraction of Light',
      description: 'Kırılma İndisi Hesabı',
      descriptionEn: 'Refractive Index Calculation',
      groupNameAr: 'انكسار الضوء',
      descriptionAr: 'حساب معامل الانكسار',
      latex: 'n = c_0 / v',
      targetQuantityId: 'refractiveIndex_n',
      requiredQuantityIds: ['lightSpeed_v'],
      isValid: (v, userIds) => v['lightSpeed_v']! != 0,
      calculate: (v) => 299792458.0 / v['lightSpeed_v']!,
    ),
    Formula(
      id: 'vel_from_refractive_index',
      groupName: 'Işığın Kırılması',
      groupNameEn: 'Refraction of Light',
      description: 'Ortamdaki Işık Hızı Hesabı',
      descriptionEn: 'Speed of Light in Medium',
      groupNameAr: 'انكسار الضوء',
      descriptionAr: 'حساب سرعة الضوء في الوسط',
      latex: 'v = c_0 / n',
      targetQuantityId: 'lightSpeed_v',
      requiredQuantityIds: ['refractiveIndex_n'],
      isValid: (v, userIds) => v['refractiveIndex_n']! != 0,
      calculate: (v) => 299792458.0 / v['refractiveIndex_n']!,
    ),

    // ==========================================
    // 35. İNCE MERCEK (1/f = 1/do + 1/di)
    // ==========================================
    Formula(
      id: 'focal_from_dodi',
      groupName: 'İnce Mercek',
      groupNameEn: 'Thin Lens',
      description: 'Odak Uzaklığı Hesabı',
      descriptionEn: 'Focal Length Calculation',
      groupNameAr: 'العدسة الرقيقة',
      descriptionAr: 'حساب البعد البؤري',
      latex: 'f = \\frac{d_o \\cdot d_i}{d_o + d_i}',
      targetQuantityId: 'focalLength_f',
      requiredQuantityIds: ['objectDistance_do', 'imageDistance_di'],
      isValid: (v, userIds) => (v['objectDistance_do']! + v['imageDistance_di']!) != 0,
      calculate: (v) =>
          (v['objectDistance_do']! * v['imageDistance_di']!) /
          (v['objectDistance_do']! + v['imageDistance_di']!),
    ),
    Formula(
      id: 'object_dist_from_fdi',
      groupName: 'İnce Mercek',
      groupNameEn: 'Thin Lens',
      description: 'Cisim Uzaklığı Hesabı',
      descriptionEn: 'Object Distance Calculation',
      groupNameAr: 'العدسة الرقيقة',
      descriptionAr: 'حساب بعد الجسم',
      latex: 'd_o = \\frac{f \\cdot d_i}{d_i - f}',
      targetQuantityId: 'objectDistance_do',
      requiredQuantityIds: ['focalLength_f', 'imageDistance_di'],
      isValid: (v, userIds) => (v['imageDistance_di']! - v['focalLength_f']!) != 0,
      calculate: (v) =>
          (v['focalLength_f']! * v['imageDistance_di']!) /
          (v['imageDistance_di']! - v['focalLength_f']!),
    ),
    Formula(
      id: 'image_dist_from_fdo',
      groupName: 'İnce Mercek',
      groupNameEn: 'Thin Lens',
      description: 'Görüntü Uzaklığı Hesabı',
      descriptionEn: 'Image Distance Calculation',
      groupNameAr: 'العدسة الرقيقة',
      descriptionAr: 'حساب بعد الصورة',
      latex: 'd_i = \\frac{f \\cdot d_o}{d_o - f}',
      targetQuantityId: 'imageDistance_di',
      requiredQuantityIds: ['focalLength_f', 'objectDistance_do'],
      isValid: (v, userIds) => (v['objectDistance_do']! - v['focalLength_f']!) != 0,
      calculate: (v) =>
          (v['focalLength_f']! * v['objectDistance_do']!) /
          (v['objectDistance_do']! - v['focalLength_f']!),
    ),
  ];
}
