import 'package:flutter/widgets.dart';

import '../../l10n/app_localizations.dart';
import '../utils/bidi.dart';

export '../../l10n/app_localizations.dart';

/// Diller arası değişmeyen sabit metinler (ARB'ye taşınmadı).
extension AppLocalizationsConstants on AppLocalizations {
  String get languageCode => localeName;

  // Marka adı RTL metinde de "Physics Calc+" sırasında kalsın.
  String get appTitle =>
      languageCode == 'ar' ? ltrIsolate('Physics Calc+') : 'Physics Calc+';
  String get converterTitle => 'Physics Converter';
  String get licenseGpl => 'GNU General Public License v3.0 (GPL-3.0)';
  String get developedBy => 'Developed with ♥ by Mogz';
  String get appVersion => 'v1.2.0';
  String get githubLink => 'GitHub';
}

extension AppLocalizationsExtension on BuildContext {
  AppLocalizations get loc => AppLocalizations.of(this);
}

extension AppLocalizationsTextStyle on AppLocalizations {
  /// Arapça harfler birbirine bağlandığı için harf aralığı verilirse yazı
  /// kopuk görünür; Arapça'da her zaman 0 döner.
  double letterSpacing(double value) => languageCode == 'ar' ? 0 : value;
}
