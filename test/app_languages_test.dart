import 'package:flutter_test/flutter_test.dart';
import 'package:absorb/l10n/app_localizations.dart';
import 'package:absorb/services/app_languages.dart';

void main() {
  test('el selector ofrece todos los idiomas traducidos', () {
    expect(appLanguageNames.keys.toSet(),
        AppLocalizations.supportedLocales.map((l) => l.languageCode).toSet());
  });
}
