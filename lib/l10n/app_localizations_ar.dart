// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get navCalculator => 'الحاسبة';

  @override
  String get navConverter => 'المحوّل';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get addValue => 'إضافة قيمة';

  @override
  String get viewReport => 'عرض تقرير الحل';

  @override
  String viewReportWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قيمة',
      many: '$count قيمة',
      few: '$count قيم',
      two: 'قيمتان',
      one: 'قيمة واحدة',
      zero: 'لا قيم',
    );
    return 'عرض تقرير الحل ($_temp0)';
  }

  @override
  String get clearInputs => 'مسح المدخلات';

  @override
  String get deleteRow => 'حذف الصف';

  @override
  String get selectQuantity => 'اختيار كمية فيزيائية';

  @override
  String get searchQuantityHint =>
      'ابحث عن كمية أو رمز (مثال: القدرة، W، v)...';

  @override
  String get all => 'الكل';

  @override
  String get noResults => 'لا توجد نتائج';

  @override
  String get knownValuesHeader => 'القيم المعلومة';

  @override
  String get verticalCardsSubtitle => 'بطاقات إدخال عمودية';

  @override
  String derivedCountBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم اشتقاق $count كمية جديدة بالتسلسل!',
      many: 'تم اشتقاق $count كمية جديدة بالتسلسل!',
      few: 'تم اشتقاق $count كميات جديدة بالتسلسل!',
      two: 'تم اشتقاق كميتين جديدتين بالتسلسل!',
      one: 'تم اشتقاق كمية جديدة بالتسلسل!',
      zero: 'لم تُشتق كميات جديدة',
    );
    return '$_temp0';
  }

  @override
  String get inspect => 'استعراض';

  @override
  String get enterValueHint => 'أدخل القيمة (مثال: 10.5)';

  @override
  String get unit => 'الوحدة';

  @override
  String get invalidInputWarning =>
      'الرجاء اختيار كمية فيزيائية وإدخال قيمة عددية صحيحة.';

  @override
  String get solutionReport => 'تقرير الحل';

  @override
  String get chainedInferenceEngine => 'محرك الاستنتاج المتسلسل';

  @override
  String derivedQuantitiesTitle(int count) {
    return 'الكميات المشتقة الجديدة ($count)';
  }

  @override
  String get noDerivedQuantitiesWarning =>
      'تعذّر اشتقاق كمية فيزيائية جديدة من المعطيات المدخلة. جرّب إضافة معطيات أخرى.';

  @override
  String get solutionTreeTitle => 'شجرة الحل خطوة بخطوة';

  @override
  String stepIndex(int index) {
    return 'الخطوة $index';
  }

  @override
  String stepsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خطوة',
      many: '$count خطوة',
      few: '$count خطوات',
      two: 'خطوتان',
      one: 'خطوة واحدة',
      zero: 'لا خطوات',
    );
    return '$_temp0';
  }

  @override
  String get usedParameters => 'المعطيات المستخدمة:';

  @override
  String get initialInputsNormalized =>
      'المدخلات الأولية (محوَّلة إلى وحدات SI):';

  @override
  String get quantityToConvert => 'الكمية المراد تحويلها';

  @override
  String get valueToConvert => 'القيمة المراد تحويلها';

  @override
  String get fromUnit => 'من وحدة';

  @override
  String get toUnit => 'إلى وحدة';

  @override
  String get swapUnits => 'تبديل الوحدتين';

  @override
  String allEquivalentUnits(String name) {
    return 'جميع الوحدات المكافئة ($name)';
  }

  @override
  String get siBaseUnit => 'وحدة SI الأساسية';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get calcEngineSection => 'محرك الحساب';

  @override
  String get decimalPrecision => 'الدقة العشرية';

  @override
  String get decimalPrecisionSubtitle => 'الافتراضي 4 منازل (تنسيق ذكي)';

  @override
  String get digitsCount => '4 منازل';

  @override
  String get autoSiNormalization => 'التحويل التلقائي إلى وحدات SI';

  @override
  String get autoSiSubtitle =>
      'تُحوَّل الوحدات المختلفة إلى وحدات SI الأساسية قبل الحساب';

  @override
  String get zeroDivisionGuard => 'الحماية من القسمة على صفر';

  @override
  String get zeroDivisionSubtitle => 'يتم التحقق من القيود الرياضية (isValid)';

  @override
  String get appearanceSection => 'المظهر';

  @override
  String get themeSetting => 'السمة';

  @override
  String get themeSystem => 'افتراضي النظام';

  @override
  String get themeLight => 'سمة فاتحة';

  @override
  String get themeDark => 'سمة داكنة';

  @override
  String get languageSetting => 'اللغة / Language';

  @override
  String get turkish => 'التركية (TR)';

  @override
  String get english => 'الإنجليزية (EN)';

  @override
  String get cardArchitecture => 'بنية البطاقات';

  @override
  String get cardArchitectureSubtitle => 'تصميم بطاقات عمودية متراصة';

  @override
  String get active => 'مفعّل';

  @override
  String get aboutSection => 'حول التطبيق والترخيص';

  @override
  String get license => 'الترخيص';

  @override
  String get privacyFdroid => 'F-Droid والخصوصية';

  @override
  String get privacySubtitle =>
      'يعمل دون اتصال 100%، بلا أي متتبّعات، ومفتوح المصدر بالكامل';

  @override
  String get onboardingSkip => 'تخطي';

  @override
  String get onboardingNext => 'التالي';

  @override
  String get onboardingStart => 'ابدأ';

  @override
  String get onboardingPage1Title => 'حلّ المسائل\nالفيزيائية';

  @override
  String get onboardingPage1Subtitle =>
      'اشتق كميات فيزيائية جديدة تلقائيًا من مدخلاتك باستخدام محرك الاستنتاج المتسلسل.';

  @override
  String get onboardingPage1Feature1 => 'بطاقات إدخال عمودية';

  @override
  String get onboardingPage1Feature2 => 'تسلسل تلقائي للقوانين';

  @override
  String get onboardingPage1Feature3 => 'تقرير حل خطوة بخطوة';

  @override
  String get onboardingPage2Title => 'اختر تفضيلاتك';

  @override
  String get onboardingPage2Subtitle =>
      'اختر اللغة والسمة الآن، ويمكنك تغييرهما لاحقًا من الإعدادات.';

  @override
  String get onboardingPage2ThemeLabel => 'السمة';

  @override
  String get onboardingPage2LangLabel => 'اللغة / Language';

  @override
  String get systemDefault => 'النظام';

  @override
  String get onboardingPage3Title => 'كيف أستخدم التطبيق؟';

  @override
  String get onboardingPage3Subtitle =>
      'ابدأ حلّ المسائل الفيزيائية في خطوات قليلة!';

  @override
  String get onboardingPage3Step1 =>
      '1. اضغط «إضافة قيمة» لإضافة الكميات الفيزيائية';

  @override
  String get onboardingPage3Step2 =>
      '2. أدخل الكمية والقيمة والوحدة في كل بطاقة';

  @override
  String get onboardingPage3Step3 => '3. يشتق المحرك القيم الجديدة تلقائيًا';

  @override
  String get onboardingPage3Step4 => '4. اضغط «عرض تقرير الحل» لتحليل مفصّل';

  @override
  String get viewOnboardingAgain => 'عرض دليل الاستخدام مرة أخرى';

  @override
  String get viewOnboardingSubtitle => 'إعادة فتح دليل التطبيق من البداية';

  @override
  String get arabic => 'العربية (AR)';
}
