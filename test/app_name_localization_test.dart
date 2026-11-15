import 'dart:ui';
import 'package:flutter_test/flutter_test.dart';

String resolveAppTitle(Locale primaryLocale) {
  return primaryLocale.languageCode.toLowerCase() == 'ar' ? 'الصناعية' : 'Senaeya';
}

void main() {
  group('App Name Localization Tests', () {
    test('Returns Arabic name when primary language is Arabic', () {
      expect(resolveAppTitle(const Locale('ar')), equals('الصناعية'));
      expect(resolveAppTitle(const Locale('ar', 'SA')), equals('الصناعية'));
      expect(resolveAppTitle(const Locale('ar', 'AE')), equals('الصناعية'));
      expect(resolveAppTitle(const Locale('ar', 'EG')), equals('الصناعية'));
    });

    test('Returns Senaeya when primary language is English', () {
      expect(resolveAppTitle(const Locale('en')), equals('Senaeya'));
      expect(resolveAppTitle(const Locale('en', 'US')), equals('Senaeya'));
      expect(resolveAppTitle(const Locale('en', 'GB')), equals('Senaeya'));
    });

    test('Returns Senaeya when primary language is any other non-Arabic language', () {
      expect(resolveAppTitle(const Locale('bn')), equals('Senaeya'));
      expect(resolveAppTitle(const Locale('hi')), equals('Senaeya'));
      expect(resolveAppTitle(const Locale('ur')), equals('Senaeya'));
      expect(resolveAppTitle(const Locale('fil')), equals('Senaeya'));
      expect(resolveAppTitle(const Locale('fr')), equals('Senaeya'));
      expect(resolveAppTitle(const Locale('es')), equals('Senaeya'));
      expect(resolveAppTitle(const Locale('de')), equals('Senaeya'));
      expect(resolveAppTitle(const Locale('zh')), equals('Senaeya'));
    });

    test('Only primary language determines the name even if Arabic exists in preferred list', () {
      final preferredLocales = [
        const Locale('en', 'US'),
        const Locale('ar', 'SA'),
      ];
      final primaryLocale = preferredLocales.first;
      expect(resolveAppTitle(primaryLocale), equals('Senaeya'));

      final preferredLocalesArabicPrimary = [
        const Locale('ar', 'SA'),
        const Locale('en', 'US'),
      ];
      final primaryArabic = preferredLocalesArabicPrimary.first;
      expect(resolveAppTitle(primaryArabic), equals('الصناعية'));
    });
  });
}

