import 'package:pure_dart_ui/pure_dart_ui.dart';
import 'package:test/test.dart';

void main() {
  group('Locale', () {
    test('constructor exposes language and country subtags', () {
      const locale = Locale('fr', 'CH');

      expect(locale.languageCode, 'fr');
      expect(locale.countryCode, 'CH');
      expect(locale.scriptCode, isNull);
    });

    test('fromSubtags defaults to undefined language', () {
      const locale = Locale.fromSubtags(scriptCode: 'Latn', countryCode: 'US');

      expect(locale.languageCode, 'und');
      expect(locale.scriptCode, 'Latn');
      expect(locale.countryCode, 'US');
    });

    test('deprecated language subtags canonicalize to preferred values', () {
      expect(const Locale('iw').languageCode, 'he');
      expect(const Locale('in').languageCode, 'id');
      expect(const Locale('ji').languageCode, 'yi');
      expect(const Locale('jw').languageCode, 'jv');
    });

    test('deprecated region subtags canonicalize to preferred values', () {
      expect(const Locale('de', 'DD').countryCode, 'DE');
      expect(const Locale('de', 'DE'), const Locale('de', 'DD'));
    });

    test('empty country subtag is equal to an absent country subtag', () {
      const absent = Locale('en');
      const empty = Locale('en', '');

      expect(absent, empty);
      expect(empty, absent);
      expect(absent.hashCode, empty.hashCode);
    });

    test('toString uses underscores for debugging form', () {
      const locale = Locale.fromSubtags(
        languageCode: 'zh',
        scriptCode: 'Hans',
        countryCode: 'CN',
      );

      expect(locale.toString(), 'zh_Hans_CN');
    });

    test('toLanguageTag uses hyphens in BCP47 form', () {
      const locale = Locale.fromSubtags(
        languageCode: 'zh',
        scriptCode: 'Hans',
        countryCode: 'CN',
      );

      expect(locale.toLanguageTag(), 'zh-Hans-CN');
    });

    test('omitted script and country subtags are omitted from string forms',
        () {
      const locale = Locale('en');

      expect(locale.toString(), 'en');
      expect(locale.toLanguageTag(), 'en');
    });
  });
}
