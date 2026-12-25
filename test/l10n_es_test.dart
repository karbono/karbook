import 'dart:convert';
import 'dart:io';

import 'package:absorb/l10n/app_localizations_es.dart';
import 'package:absorb/services/wording.dart';
import 'package:flutter_test/flutter_test.dart';

Map<String, String> _arb(String lang) {
  final raw = jsonDecode(File('lib/l10n/app_$lang.arb').readAsStringSync())
      as Map<String, dynamic>;
  return {
    for (final e in raw.entries)
      if (!e.key.startsWith('@')) e.key: e.value as String,
  };
}

Set<String> _placeholders(String s) =>
    RegExp(r'\{(\w+)\s*(?=[,}])').allMatches(s).map((m) => m[1]!).toSet();

void main() {
  final en = _arb('en');
  final es = _arb('es');

  test('Spanish covers every English string', () {
    expect(en.keys.where((k) => !es.containsKey(k)), isEmpty);
  });

  test('Spanish keeps the same placeholders', () {
    final bad = en.keys.where((k) {
      final a = _placeholders(en[k]!);
      final b = _placeholders(es[k] ?? '');
      return a.length != b.length || !a.containsAll(b);
    });
    // ICU branches such as {Apply} look like placeholders but get translated.
    expect(bad.where((k) => !en[k]!.contains(', plural,')), isEmpty);
  });

  test('classic wording never puts English into a Spanish app', () {
    classicWordingNotifier.value = true;
    addTearDown(() => classicWordingNotifier.value = false);
    expect(Wording.from(AppLocalizationsEs()).absorb, 'Reproducir');
  });
}
