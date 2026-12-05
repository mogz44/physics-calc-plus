enum PhysicsCategory {
  mechanics('Mekanik', 'Mechanics', 'الميكانيكا', '⚙️'),
  electricity('Elektrik & Manyetizma', 'Electricity & Magnetism', 'الكهرباء والمغناطيسية', '⚡'),
  thermodynamics('Termodinamik', 'Thermodynamics', 'الديناميكا الحرارية', '🔥'),
  wavesOptics('Dalga & Optik', 'Waves & Optics', 'الموجات والبصريات', '🌊');

  final String labelTr;
  final String labelEn;
  final String labelAr;
  final String icon;

  const PhysicsCategory(this.labelTr, this.labelEn, this.labelAr, this.icon);

  String getLocalizedLabel(String langCode) {
    switch (langCode) {
      case 'en':
        return labelEn;
      case 'ar':
        return labelAr;
      default:
        return labelTr;
    }
  }

  String get label => labelTr;
}
