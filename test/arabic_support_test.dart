import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:physics_calc/app.dart';
import 'package:physics_calc/core/localization/app_localizations.dart';
import 'package:physics_calc/core/settings/app_settings_controller.dart';
import 'package:physics_calc/core/settings/app_settings_scope.dart';
import 'package:physics_calc/data/standard_formulas.dart';
import 'package:physics_calc/data/standard_quantities.dart';
import 'package:physics_calc/data/standard_units.dart';
import 'package:physics_calc/models/physics_category.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _arabicLetters = RegExp(r'[\u0600-\u06FF]');

Future<AppSettingsController> _pumpApp(
  WidgetTester tester, {
  required Locale? locale,
  bool firstRun = false,
  Size size = const Size(800, 1200),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  final controller = AppSettingsController();
  await controller.loadSettings();
  await controller.setLocale(locale);

  await tester.pumpWidget(
    AppSettingsScope(
      controller: controller,
      child: PhysicsCalcApp(
        settingsController: controller,
        isFirstRun: firstRun,
      ),
    ),
  );
  await tester.pumpAndSettle();
  return controller;
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({'is_first_run': false});
  });

  group('Arapça veri', () {
    test('her büyüklük, birim, formül ve kategori için Arapça ad var', () {
      for (final q in StandardQuantities.all) {
        expect(q.nameAr, isNotNull, reason: q.id);
        expect(_arabicLetters.hasMatch(q.nameAr!), isTrue, reason: q.id);
        expect(q.getLocalizedName('ar'), q.nameAr);
      }
      for (final q in StandardQuantities.all) {
        final units = StandardUnits.getUnitsForQuantity(q.id);
        expect(units, isNotEmpty, reason: q.id);
        for (final u in units) {
          expect(u.nameAr, isNotNull, reason: '${u.quantityId}/${u.id}');
          expect(u.nameAr!.trim(), isNotEmpty, reason: u.id);
        }
      }
      for (final f in StandardFormulas.all) {
        expect(_arabicLetters.hasMatch(f.groupNameAr ?? ''), isTrue, reason: f.id);
        expect(_arabicLetters.hasMatch(f.descriptionAr ?? ''), isTrue, reason: f.id);
      }
      for (final c in PhysicsCategory.values) {
        expect(_arabicLetters.hasMatch(c.getLocalizedLabel('ar')), isTrue);
      }
    });

    test('Arapça adı olmayan nesne Türkçe adına döner', () {
      final q = StandardQuantities.mass.copyWith(nameAr: '');
      expect(q.getLocalizedName('ar'), q.name);
    });
  });

  group('Arapça arayüz', () {
    testWidgets('ar yerel ayarı RTL yönünde ve Arapça metinle açılır', (tester) async {
      await _pumpApp(tester, locale: const Locale('ar'));

      final dir = Directionality.of(tester.element(find.byType(Scaffold).first));
      expect(dir, TextDirection.rtl);
      expect(find.text('الحاسبة'), findsOneWidget);
      expect(find.text('المحوّل'), findsOneWidget);
      expect(find.text('الإعدادات'), findsOneWidget);
      expect(find.text('اختيار كمية فيزيائية'), findsNWidgets(2));
      expect(tester.takeException(), isNull);
    });

    testWidgets('Türkçe ve İngilizce LTR kalır', (tester) async {
      await _pumpApp(tester, locale: const Locale('en'));
      expect(Directionality.of(tester.element(find.byType(Scaffold).first)),
          TextDirection.ltr);
    });

    testWidgets('sistem dili Arapça ise uygulama Arapça açılır', (tester) async {
      tester.platformDispatcher.localesTestValue = const [Locale('ar', 'SA')];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);
      await _pumpApp(tester, locale: null);
      expect(find.text('الحاسبة'), findsOneWidget);
    });

    testWidgets('desteklenmeyen sistem dilinde Türkçe yedeği korunur', (tester) async {
      tester.platformDispatcher.localesTestValue = const [Locale('de', 'DE')];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);
      await _pumpApp(tester, locale: null);
      expect(find.text('Hesaplayıcı'), findsOneWidget);
    });

    // Not: testlerdeki Ahem yazı tipi gerçek yazı tiplerinden çok geniştir, bu
    // yüzden dar telefon genişlikleri burada değil gerçek yazı tipiyle elle denendi.
    {
      testWidgets('RTL ekranlarda taşma yok', (tester) async {
        await _pumpApp(tester, locale: const Locale('ar'));

        // Hesaplayıcı: büyüklük seçici
        await tester.tap(find.text('اختيار كمية فيزيائية').first);
        await tester.pumpAndSettle();
        expect(find.textContaining('الكتلة'), findsWidgets);
        expect(tester.takeException(), isNull);
        await tester.tapAt(const Offset(10, 10)); // modalı kapat
        await tester.pumpAndSettle();

        // Dönüştürücü
        await tester.tap(find.text('المحوّل'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);

        // Ayarlar
        await tester.tap(find.text('الإعدادات'));
        await tester.pumpAndSettle();
        expect(find.text('العربية (AR)'), findsWidgets);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('onboarding RTL açılır ve sayfalar gezilir', (tester) async {
      await _pumpApp(tester, locale: const Locale('ar'), firstRun: true);
      expect(find.text('تخطي'), findsOneWidget);
      for (var i = 0; i < 2; i++) {
        await tester.tap(find.text('التالي'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }
      expect(find.text('ابدأ'), findsOneWidget);
    });
  });

  group('Dil seçici', () {
    testWidgets('ayarlardaki seçiciden Arapça seçilince uygulanır ve kaydedilir',
        (tester) async {
      final controller = await _pumpApp(tester, locale: const Locale('en'));

      await tester.tap(find.text('Settings'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('English (EN)'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Arabic (AR)'));
      await tester.pumpAndSettle();

      expect(controller.locale, const Locale('ar'));
      expect(find.text('الإعدادات'), findsWidgets);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('pref_language_code'), 'ar');

      // Yeniden yükleme sonrası Arapça korunur.
      final reloaded = AppSettingsController();
      await reloaded.loadSettings();
      expect(reloaded.locale, const Locale('ar'));
    });

    testWidgets('onboarding seçicisinde Arapça seçilebilir', (tester) async {
      final controller =
          await _pumpApp(tester, locale: const Locale('en'), firstRun: true);
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      final arabic = find.text('Arabic (AR)');
      await tester.ensureVisible(arabic);
      await tester.tap(arabic);
      await tester.pumpAndSettle();
      expect(controller.locale, const Locale('ar'));
    });
  });

  group('Düzeltmeler', () {
    testWidgets('onboarding başlığı üç dilde gerçek satır sonu içerir', (tester) async {
      for (final code in ['tr', 'en', 'ar']) {
        await _pumpApp(tester, locale: Locale(code), firstRun: true);
        final title = AppLocalizations.of(
                tester.element(find.byType(Scaffold).first))
            .onboardingPage1Title;
        expect(title.contains('\n'), isTrue, reason: code);
        expect(title.contains(r'\n'), isFalse, reason: code);
      }
    });

    testWidgets('büyüklük aramasında Arapça ad bulunur', (tester) async {
      await _pumpApp(tester, locale: const Locale('ar'));
      await tester.tap(find.text('اختيار كمية فيزيائية').first);
      await tester.pumpAndSettle();

      Finder result(String text) => find.descendant(
          of: find.byType(ListTile), matching: find.textContaining(text));

      await tester.enterText(find.byType(TextField).last, 'الكتلة');
      await tester.pumpAndSettle();
      expect(result('الكتلة'), findsWidgets);
      expect(result('السرعة'), findsNothing);

      // Türkçe, İngilizce ve sembol aramaları çalışmaya devam eder.
      for (final query in ['kütle', 'Mass']) {
        await tester.enterText(find.byType(TextField).last, query);
        await tester.pumpAndSettle();
        expect(result('الكتلة'), findsWidgets, reason: query);
      }
    });
  });
}
