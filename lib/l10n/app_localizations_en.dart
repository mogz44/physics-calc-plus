// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get navCalculator => 'Calculator';

  @override
  String get navConverter => 'Converter';

  @override
  String get navSettings => 'Settings';

  @override
  String get addValue => 'Add Value';

  @override
  String get viewReport => 'View Solution Report';

  @override
  String viewReportWithCount(int count) {
    return 'View Solution Report ($count Values)';
  }

  @override
  String get clearInputs => 'Clear Inputs';

  @override
  String get deleteRow => 'Delete Row';

  @override
  String get selectQuantity => 'Select Physical Quantity';

  @override
  String get searchQuantityHint =>
      'Search quantity or symbol (e.g. Power, W, v)...';

  @override
  String get all => 'All';

  @override
  String get noResults => 'No results found';

  @override
  String get knownValuesHeader => 'KNOWN VALUES';

  @override
  String get verticalCardsSubtitle => 'Vertical Input Cards';

  @override
  String derivedCountBanner(int count) {
    return '$count new quantities derived in chain!';
  }

  @override
  String get inspect => 'Inspect';

  @override
  String get enterValueHint => 'Enter value (e.g. 10.5)';

  @override
  String get unit => 'Unit';

  @override
  String get invalidInputWarning =>
      'Please enter a valid quantity and numerical value.';

  @override
  String get solutionReport => 'Solution Report';

  @override
  String get chainedInferenceEngine => 'Chained Inference Engine';

  @override
  String derivedQuantitiesTitle(int count) {
    return 'Derived Quantities ($count)';
  }

  @override
  String get noDerivedQuantitiesWarning =>
      'No new quantities could be derived with the provided parameters. Try adding more parameters.';

  @override
  String get solutionTreeTitle => 'Step-by-Step Solution Tree';

  @override
  String stepIndex(int index) {
    return 'Step $index';
  }

  @override
  String stepsCount(int count) {
    return '$count Steps';
  }

  @override
  String get usedParameters => 'Used Parameters:';

  @override
  String get initialInputsNormalized => 'Initial Inputs (SI Normalized):';

  @override
  String get quantityToConvert => 'Quantity to Convert';

  @override
  String get valueToConvert => 'Value to Convert';

  @override
  String get fromUnit => 'From Unit';

  @override
  String get toUnit => 'To Unit';

  @override
  String get swapUnits => 'Swap Units';

  @override
  String allEquivalentUnits(String name) {
    return 'All Equivalent Units ($name)';
  }

  @override
  String get siBaseUnit => 'SI Base Unit';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get calcEngineSection => 'CALCULATION ENGINE';

  @override
  String get decimalPrecision => 'Decimal Precision';

  @override
  String get decimalPrecisionSubtitle => 'Default 4 digits (Smart formatting)';

  @override
  String get digitsCount => '4 Digits';

  @override
  String get autoSiNormalization => 'Automatic SI Normalization';

  @override
  String get autoSiSubtitle => 'Units converted to SI base before calculation';

  @override
  String get zeroDivisionGuard => 'Division by Zero Guard';

  @override
  String get zeroDivisionSubtitle =>
      'Mathematical constraints (isValid) validated';

  @override
  String get appearanceSection => 'APPEARANCE';

  @override
  String get themeSetting => 'Theme';

  @override
  String get themeSystem => 'System Default';

  @override
  String get themeLight => 'Light Theme';

  @override
  String get themeDark => 'Dark Theme';

  @override
  String get languageSetting => 'Language';

  @override
  String get turkish => 'Turkish (TR)';

  @override
  String get english => 'English (EN)';

  @override
  String get cardArchitecture => 'Card Architecture';

  @override
  String get cardArchitectureSubtitle => 'Vertical Stacked Card Design';

  @override
  String get active => 'Active';

  @override
  String get aboutSection => 'ABOUT & LICENSE';

  @override
  String get license => 'License';

  @override
  String get privacyFdroid => 'F-Droid & Privacy';

  @override
  String get privacySubtitle =>
      '100% Offline, Zero Trackers, Fully Open Source';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingStart => 'Get Started';

  @override
  String get onboardingPage1Title => 'Solve Physics\\nCalculations';

  @override
  String get onboardingPage1Subtitle =>
      'Automatically derive new physical quantities from your inputs using the Chained Inference Engine.';

  @override
  String get onboardingPage1Feature1 => 'Vertical stacked input cards';

  @override
  String get onboardingPage1Feature2 => 'Automatic formula chaining';

  @override
  String get onboardingPage1Feature3 => 'Step-by-step solution report';

  @override
  String get onboardingPage2Title => 'Choose Your Preferences';

  @override
  String get onboardingPage2Subtitle =>
      'Set your language and theme now. You can change them anytime in Settings.';

  @override
  String get onboardingPage2ThemeLabel => 'Theme';

  @override
  String get onboardingPage2LangLabel => 'Language';

  @override
  String get systemDefault => 'System';

  @override
  String get onboardingPage3Title => 'How to Use?';

  @override
  String get onboardingPage3Subtitle =>
      'Start solving physics problems in just a few steps!';

  @override
  String get onboardingPage3Step1 =>
      '1. Tap \"Add Value\" to add physical quantities';

  @override
  String get onboardingPage3Step2 =>
      '2. Enter quantity, value and unit for each card';

  @override
  String get onboardingPage3Step3 =>
      '3. The engine automatically derives new values';

  @override
  String get onboardingPage3Step4 =>
      '4. Tap \"View Report\" for detailed analysis';

  @override
  String get viewOnboardingAgain => 'View Onboarding Again';

  @override
  String get viewOnboardingSubtitle =>
      'Reopen the app guide from the beginning';

  @override
  String get arabic => 'Arabic (AR)';
}
