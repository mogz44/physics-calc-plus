import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('tr'),
  ];

  /// No description provided for @navCalculator.
  ///
  /// In en, this message translates to:
  /// **'Calculator'**
  String get navCalculator;

  /// No description provided for @navConverter.
  ///
  /// In en, this message translates to:
  /// **'Converter'**
  String get navConverter;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @addValue.
  ///
  /// In en, this message translates to:
  /// **'Add Value'**
  String get addValue;

  /// No description provided for @viewReport.
  ///
  /// In en, this message translates to:
  /// **'View Solution Report'**
  String get viewReport;

  /// No description provided for @viewReportWithCount.
  ///
  /// In en, this message translates to:
  /// **'View Solution Report ({count} Values)'**
  String viewReportWithCount(int count);

  /// No description provided for @clearInputs.
  ///
  /// In en, this message translates to:
  /// **'Clear Inputs'**
  String get clearInputs;

  /// No description provided for @deleteRow.
  ///
  /// In en, this message translates to:
  /// **'Delete Row'**
  String get deleteRow;

  /// No description provided for @selectQuantity.
  ///
  /// In en, this message translates to:
  /// **'Select Physical Quantity'**
  String get selectQuantity;

  /// No description provided for @searchQuantityHint.
  ///
  /// In en, this message translates to:
  /// **'Search quantity or symbol (e.g. Power, W, v)...'**
  String get searchQuantityHint;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @noResults.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get noResults;

  /// No description provided for @knownValuesHeader.
  ///
  /// In en, this message translates to:
  /// **'KNOWN VALUES'**
  String get knownValuesHeader;

  /// No description provided for @verticalCardsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Vertical Input Cards'**
  String get verticalCardsSubtitle;

  /// No description provided for @derivedCountBanner.
  ///
  /// In en, this message translates to:
  /// **'{count} new quantities derived in chain!'**
  String derivedCountBanner(int count);

  /// No description provided for @inspect.
  ///
  /// In en, this message translates to:
  /// **'Inspect'**
  String get inspect;

  /// No description provided for @enterValueHint.
  ///
  /// In en, this message translates to:
  /// **'Enter value (e.g. 10.5)'**
  String get enterValueHint;

  /// No description provided for @unit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get unit;

  /// No description provided for @invalidInputWarning.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid quantity and numerical value.'**
  String get invalidInputWarning;

  /// No description provided for @solutionReport.
  ///
  /// In en, this message translates to:
  /// **'Solution Report'**
  String get solutionReport;

  /// No description provided for @chainedInferenceEngine.
  ///
  /// In en, this message translates to:
  /// **'Chained Inference Engine'**
  String get chainedInferenceEngine;

  /// No description provided for @derivedQuantitiesTitle.
  ///
  /// In en, this message translates to:
  /// **'Derived Quantities ({count})'**
  String derivedQuantitiesTitle(int count);

  /// No description provided for @noDerivedQuantitiesWarning.
  ///
  /// In en, this message translates to:
  /// **'No new quantities could be derived with the provided parameters. Try adding more parameters.'**
  String get noDerivedQuantitiesWarning;

  /// No description provided for @solutionTreeTitle.
  ///
  /// In en, this message translates to:
  /// **'Step-by-Step Solution Tree'**
  String get solutionTreeTitle;

  /// No description provided for @stepIndex.
  ///
  /// In en, this message translates to:
  /// **'Step {index}'**
  String stepIndex(int index);

  /// No description provided for @stepsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Steps'**
  String stepsCount(int count);

  /// No description provided for @usedParameters.
  ///
  /// In en, this message translates to:
  /// **'Used Parameters:'**
  String get usedParameters;

  /// No description provided for @initialInputsNormalized.
  ///
  /// In en, this message translates to:
  /// **'Initial Inputs (SI Normalized):'**
  String get initialInputsNormalized;

  /// No description provided for @quantityToConvert.
  ///
  /// In en, this message translates to:
  /// **'Quantity to Convert'**
  String get quantityToConvert;

  /// No description provided for @valueToConvert.
  ///
  /// In en, this message translates to:
  /// **'Value to Convert'**
  String get valueToConvert;

  /// No description provided for @fromUnit.
  ///
  /// In en, this message translates to:
  /// **'From Unit'**
  String get fromUnit;

  /// No description provided for @toUnit.
  ///
  /// In en, this message translates to:
  /// **'To Unit'**
  String get toUnit;

  /// No description provided for @swapUnits.
  ///
  /// In en, this message translates to:
  /// **'Swap Units'**
  String get swapUnits;

  /// No description provided for @allEquivalentUnits.
  ///
  /// In en, this message translates to:
  /// **'All Equivalent Units ({name})'**
  String allEquivalentUnits(String name);

  /// No description provided for @siBaseUnit.
  ///
  /// In en, this message translates to:
  /// **'SI Base Unit'**
  String get siBaseUnit;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @calcEngineSection.
  ///
  /// In en, this message translates to:
  /// **'CALCULATION ENGINE'**
  String get calcEngineSection;

  /// No description provided for @decimalPrecision.
  ///
  /// In en, this message translates to:
  /// **'Decimal Precision'**
  String get decimalPrecision;

  /// No description provided for @decimalPrecisionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Default 4 digits (Smart formatting)'**
  String get decimalPrecisionSubtitle;

  /// No description provided for @digitsCount.
  ///
  /// In en, this message translates to:
  /// **'4 Digits'**
  String get digitsCount;

  /// No description provided for @autoSiNormalization.
  ///
  /// In en, this message translates to:
  /// **'Automatic SI Normalization'**
  String get autoSiNormalization;

  /// No description provided for @autoSiSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Units converted to SI base before calculation'**
  String get autoSiSubtitle;

  /// No description provided for @zeroDivisionGuard.
  ///
  /// In en, this message translates to:
  /// **'Division by Zero Guard'**
  String get zeroDivisionGuard;

  /// No description provided for @zeroDivisionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Mathematical constraints (isValid) validated'**
  String get zeroDivisionSubtitle;

  /// No description provided for @appearanceSection.
  ///
  /// In en, this message translates to:
  /// **'APPEARANCE'**
  String get appearanceSection;

  /// No description provided for @themeSetting.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeSetting;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System Default'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light Theme'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark Theme'**
  String get themeDark;

  /// No description provided for @languageSetting.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageSetting;

  /// No description provided for @turkish.
  ///
  /// In en, this message translates to:
  /// **'Turkish (TR)'**
  String get turkish;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English (EN)'**
  String get english;

  /// No description provided for @cardArchitecture.
  ///
  /// In en, this message translates to:
  /// **'Card Architecture'**
  String get cardArchitecture;

  /// No description provided for @cardArchitectureSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Vertical Stacked Card Design'**
  String get cardArchitectureSubtitle;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @aboutSection.
  ///
  /// In en, this message translates to:
  /// **'ABOUT & LICENSE'**
  String get aboutSection;

  /// No description provided for @license.
  ///
  /// In en, this message translates to:
  /// **'License'**
  String get license;

  /// No description provided for @privacyFdroid.
  ///
  /// In en, this message translates to:
  /// **'F-Droid & Privacy'**
  String get privacyFdroid;

  /// No description provided for @privacySubtitle.
  ///
  /// In en, this message translates to:
  /// **'100% Offline, Zero Trackers, Fully Open Source'**
  String get privacySubtitle;

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// No description provided for @onboardingNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// No description provided for @onboardingStart.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get onboardingStart;

  /// No description provided for @onboardingPage1Title.
  ///
  /// In en, this message translates to:
  /// **'Solve Physics\\nCalculations'**
  String get onboardingPage1Title;

  /// No description provided for @onboardingPage1Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Automatically derive new physical quantities from your inputs using the Chained Inference Engine.'**
  String get onboardingPage1Subtitle;

  /// No description provided for @onboardingPage1Feature1.
  ///
  /// In en, this message translates to:
  /// **'Vertical stacked input cards'**
  String get onboardingPage1Feature1;

  /// No description provided for @onboardingPage1Feature2.
  ///
  /// In en, this message translates to:
  /// **'Automatic formula chaining'**
  String get onboardingPage1Feature2;

  /// No description provided for @onboardingPage1Feature3.
  ///
  /// In en, this message translates to:
  /// **'Step-by-step solution report'**
  String get onboardingPage1Feature3;

  /// No description provided for @onboardingPage2Title.
  ///
  /// In en, this message translates to:
  /// **'Choose Your Preferences'**
  String get onboardingPage2Title;

  /// No description provided for @onboardingPage2Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Set your language and theme now. You can change them anytime in Settings.'**
  String get onboardingPage2Subtitle;

  /// No description provided for @onboardingPage2ThemeLabel.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get onboardingPage2ThemeLabel;

  /// No description provided for @onboardingPage2LangLabel.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get onboardingPage2LangLabel;

  /// No description provided for @systemDefault.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get systemDefault;

  /// No description provided for @onboardingPage3Title.
  ///
  /// In en, this message translates to:
  /// **'How to Use?'**
  String get onboardingPage3Title;

  /// No description provided for @onboardingPage3Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Start solving physics problems in just a few steps!'**
  String get onboardingPage3Subtitle;

  /// No description provided for @onboardingPage3Step1.
  ///
  /// In en, this message translates to:
  /// **'1. Tap \"Add Value\" to add physical quantities'**
  String get onboardingPage3Step1;

  /// No description provided for @onboardingPage3Step2.
  ///
  /// In en, this message translates to:
  /// **'2. Enter quantity, value and unit for each card'**
  String get onboardingPage3Step2;

  /// No description provided for @onboardingPage3Step3.
  ///
  /// In en, this message translates to:
  /// **'3. The engine automatically derives new values'**
  String get onboardingPage3Step3;

  /// No description provided for @onboardingPage3Step4.
  ///
  /// In en, this message translates to:
  /// **'4. Tap \"View Report\" for detailed analysis'**
  String get onboardingPage3Step4;

  /// No description provided for @viewOnboardingAgain.
  ///
  /// In en, this message translates to:
  /// **'View Onboarding Again'**
  String get viewOnboardingAgain;

  /// No description provided for @viewOnboardingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Reopen the app guide from the beginning'**
  String get viewOnboardingSubtitle;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic (AR)'**
  String get arabic;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
