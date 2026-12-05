// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get navCalculator => 'Hesaplayıcı';

  @override
  String get navConverter => 'Dönüştürücü';

  @override
  String get navSettings => 'Ayarlar';

  @override
  String get addValue => 'Değer Ekle';

  @override
  String get viewReport => 'Sonuç Raporunu Gör';

  @override
  String viewReportWithCount(int count) {
    return 'Sonuç Raporunu Gör ($count Değer)';
  }

  @override
  String get clearInputs => 'Girdileri Temizle';

  @override
  String get deleteRow => 'Satırı Sil';

  @override
  String get selectQuantity => 'Fiziksel Büyüklük Seç';

  @override
  String get searchQuantityHint =>
      'Büyüklük veya sembol ara (örn: Güç, W, v)...';

  @override
  String get all => 'Tümü';

  @override
  String get noResults => 'Sonuç bulunamadı';

  @override
  String get knownValuesHeader => 'BİLİNEN DEĞERLER';

  @override
  String get verticalCardsSubtitle => 'Dikey Giriş Kartları';

  @override
  String derivedCountBanner(int count) {
    return '$count yeni büyüklük zincirleme çözüldü!';
  }

  @override
  String get inspect => 'İncele';

  @override
  String get enterValueHint => 'Değer girin (örn: 10.5)';

  @override
  String get unit => 'Birim';

  @override
  String get invalidInputWarning =>
      'Lütfen geçerli veri büyüklüğü ve sayısal değer girin.';

  @override
  String get solutionReport => 'Çözüm Raporu';

  @override
  String get chainedInferenceEngine => 'Zincirleme Çıkarım Motoru';

  @override
  String derivedQuantitiesTitle(int count) {
    return 'Türetilen Yeni Büyüklükler ($count)';
  }

  @override
  String get noDerivedQuantitiesWarning =>
      'Girilen parametrelerle yeni bir fiziksel büyüklük türetilemedi. Daha fazla parametre eklemeyi deneyin.';

  @override
  String get solutionTreeTitle => 'Adım Adım Çözüm Ağacı';

  @override
  String stepIndex(int index) {
    return '$index. Adım';
  }

  @override
  String stepsCount(int count) {
    return '$count Adım';
  }

  @override
  String get usedParameters => 'Kullanılan Parametreler:';

  @override
  String get initialInputsNormalized => 'Başlangıç Girdileri (SI Normalize):';

  @override
  String get quantityToConvert => 'Dönüştürülecek Büyüklük';

  @override
  String get valueToConvert => 'Dönüştürülecek Değer';

  @override
  String get fromUnit => 'Kaynak Birim';

  @override
  String get toUnit => 'Hedef Birim';

  @override
  String get swapUnits => 'Birimleri Değiştir';

  @override
  String allEquivalentUnits(String name) {
    return 'Tüm Eşdeğer Birimler ($name)';
  }

  @override
  String get siBaseUnit => 'SI Taban Birimi';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get calcEngineSection => 'HESAPLAMA MOTORU';

  @override
  String get decimalPrecision => 'Ondalık Hassasiyeti';

  @override
  String get decimalPrecisionSubtitle =>
      'Varsayılan 4 basamak (Akıllı formatlama)';

  @override
  String get digitsCount => '4 Hane';

  @override
  String get autoSiNormalization => 'Otomatik SI Normalizasyonu';

  @override
  String get autoSiSubtitle =>
      'Farklı birimler hesaplama öncesi SI tabanına çevrilir';

  @override
  String get zeroDivisionGuard => 'Sıfıra Bölünme Koruması';

  @override
  String get zeroDivisionSubtitle =>
      'Matematiksel kısıtlar (isValid) denetlenir';

  @override
  String get appearanceSection => 'GÖRÜNÜM';

  @override
  String get themeSetting => 'Tema';

  @override
  String get themeSystem => 'Sistem Varsayılanı';

  @override
  String get themeLight => 'Açık Tema';

  @override
  String get themeDark => 'Koyu Tema';

  @override
  String get languageSetting => 'Dil / Language';

  @override
  String get turkish => 'Türkçe (TR)';

  @override
  String get english => 'İngilizce (EN)';

  @override
  String get cardArchitecture => 'Kart Mimarisi';

  @override
  String get cardArchitectureSubtitle => 'Dikey Esnek Kart (Stacked) Tasarımı';

  @override
  String get active => 'Aktif';

  @override
  String get aboutSection => 'HAKKINDA & LİSANS';

  @override
  String get license => 'Lisans';

  @override
  String get privacyFdroid => 'F-Droid ve Gizlilik';

  @override
  String get privacySubtitle =>
      '%100 Çevrimdışı, Sıfır Takipçi, Tamamen Açık Kaynak';

  @override
  String get onboardingSkip => 'Geç';

  @override
  String get onboardingNext => 'Devam';

  @override
  String get onboardingStart => 'Başla';

  @override
  String get onboardingPage1Title => 'Fizik Hesaplamalarını\\nÇöz';

  @override
  String get onboardingPage1Subtitle =>
      'Zincirleme Çıkarım Motoru ile girilen verilerden otomatik olarak yeni fiziksel büyüklükler türet.';

  @override
  String get onboardingPage1Feature1 => 'Dikey esnek girdi kartları';

  @override
  String get onboardingPage1Feature2 => 'Otomatik formül zinciri';

  @override
  String get onboardingPage1Feature3 => 'Adım adım çözüm raporu';

  @override
  String get onboardingPage2Title => 'Tercihlerini Seç';

  @override
  String get onboardingPage2Subtitle =>
      'Dil ve tema seçimini şimdi yap. Daha sonra Ayarlar\'dan değiştirebilirsin.';

  @override
  String get onboardingPage2ThemeLabel => 'Tema';

  @override
  String get onboardingPage2LangLabel => 'Dil / Language';

  @override
  String get systemDefault => 'Sistem';

  @override
  String get onboardingPage3Title => 'Nasıl Kullanılır?';

  @override
  String get onboardingPage3Subtitle =>
      'Birkaç adımda fizik problemlerini çözmeye başla!';

  @override
  String get onboardingPage3Step1 =>
      '1. \"Değer Ekle\" ile fiziksel büyüklükler ekle';

  @override
  String get onboardingPage3Step2 =>
      '2. Her karta büyüklük, değer ve birim gir';

  @override
  String get onboardingPage3Step3 =>
      '3. Motor otomatik olarak yeni değerler türetir';

  @override
  String get onboardingPage3Step4 =>
      '4. \"Çözüm Raporunu Gör\" ile detaylı analiz';

  @override
  String get viewOnboardingAgain => 'Kullanım Rehberini Tekrar Gör';

  @override
  String get viewOnboardingSubtitle => 'Uygulama rehberini baştan aç';

  @override
  String get arabic => 'Arapça (AR)';
}
