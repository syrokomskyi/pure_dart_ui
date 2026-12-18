// ignore_for_file: avoid_print

import 'package:pure_dart_ui/pure_dart_ui.dart';

void main() {
  print(const Color(0xFFAABBCC));
  print(
    const Locale.fromSubtags(
      languageCode: 'zh',
      scriptCode: 'Hans',
      countryCode: 'CN',
    ).toLanguageTag(),
  );
}
