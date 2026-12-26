import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import '../utils/app_platform.dart';

/// iOS only: present the system dictionary (UIReferenceLibraryViewController -
/// offline, the user's own downloaded dictionaries, any language). Android has
/// no equivalent (the DEFINE intent just bounces into the Google app), so it
/// returns false there and the caller shows the in-app Wiktionary sheet.
class NativeDictionary {
  static const _channel = MethodChannel('com.absorb.equalizer');

  static Future<bool> define(String word) async {
    if (!AppPlatform.isIOS) return false;
    try {
      final ok = await _channel.invokeMethod<bool>('defineWord', {'word': word});
      return ok ?? false;
    } catch (e) {
      debugPrint('[Dictionary] native define failed: $e');
      return false;
    }
  }
}

enum DictionaryStatus { found, notFound, error }

class DictionaryDefinition {
  final String definition;
  final String? example;
  const DictionaryDefinition(this.definition, this.example);
}

class DictionaryMeaning {
  final String partOfSpeech;
  final List<DictionaryDefinition> definitions;
  final List<String> synonyms;
  /// Display name of the word's language section ("German", "French"), so a
  /// foreign word's entry can be labeled. Null/"English" renders unlabeled.
  final String? language;
  const DictionaryMeaning(this.partOfSpeech, this.definitions, this.synonyms,
      {this.language});
}

class DictionaryResult {
  final DictionaryStatus status;
  final String word;
  final String? phonetic;
  final List<DictionaryMeaning> meanings;
  const DictionaryResult(this.status, this.word,
      {this.phonetic, this.meanings = const []});
}

/// Word lookups against Wiktionary's definition API, so a definition opens in
/// an in-app sheet instead of bouncing to a browser or the Google app. Covers
/// words in most languages; definitions are written in Spanish when the app is
/// in Spanish (es.wiktionary), in English otherwise or when the Spanish one
/// lacks the word. The exact capitalization is tried first (German nouns),
/// lowercase second.
class DictionaryService {
  static Future<DictionaryResult> lookup(String word,
      {String language = 'en'}) async {
    final clean = word.trim();
    if (language == 'es') {
      final spanish = await _bothCases(clean, _fetchSpanish);
      if (spanish.status == DictionaryStatus.found) return spanish;
      final english = await _bothCases(clean, _fetch);
      // a failed request is worth a retry, not a "no such word"
      if (english.status == DictionaryStatus.found) return english;
      return english.status == DictionaryStatus.error ? english : spanish;
    }
    return _bothCases(clean, _fetch);
  }

  static Future<DictionaryResult> _bothCases(String clean,
      Future<DictionaryResult> Function(String) fetch) async {
    final result = await fetch(clean);
    if (result.status == DictionaryStatus.notFound &&
        clean != clean.toLowerCase()) {
      final lower = await fetch(clean.toLowerCase());
      if (lower.status == DictionaryStatus.found) return lower;
    }
    return result;
  }

  static Future<DictionaryResult> _fetchSpanish(String word) async {
    try {
      final resp = await http.get(
        Uri.https('es.wiktionary.org', '/w/api.php', {
          'action': 'query',
          'format': 'json',
          'formatversion': '2',
          'prop': 'extracts',
          'explaintext': '1',
          'redirects': '1',
          'titles': word,
        }),
        headers: const {'User-Agent': 'Karbook audiobook app'},
      ).timeout(const Duration(seconds: 8));
      if (resp.statusCode != 200) {
        return DictionaryResult(DictionaryStatus.error, word);
      }
      final data = jsonDecode(utf8.decode(resp.bodyBytes));
      final query = data is Map<String, dynamic> ? data['query'] : null;
      final pages = query is Map<String, dynamic> ? query['pages'] : null;
      final extract = pages is List && pages.isNotEmpty
          ? (pages.first as Map)['extract'] as String?
          : null;
      final meanings = parseSpanishExtract(extract ?? '');
      if (meanings.isEmpty) {
        return DictionaryResult(DictionaryStatus.notFound, word);
      }
      return DictionaryResult(DictionaryStatus.found, word,
          meanings: meanings);
    } catch (e) {
      debugPrint('[Dictionary] Spanish lookup failed for "$word": $e');
      return DictionaryResult(DictionaryStatus.error, word);
    }
  }

  static final _heading = RegExp(r'^(={2,})\s*(.*?)\s*={2,}$');
  static final _sense = RegExp(r'^\d+(?:\s+(.+))?$');
  static final _detail = RegExp(
      r'^(Uso|Ámbito|Sinónimos?|Antónimos?|Ejemplos?|Hipónimos?|Hiperónimos?|Relacionados?|Derivados?|Nota):\s*(.*)$');
  static const _notWords = [
    'Etimología', 'Pronunciación', 'Locuciones', 'Refranes', 'Conjugación',
    'Declinación', 'Traducciones', 'Véase', 'Información', 'Referencias',
    'Compuestos', 'Derivad',
  ];

  /// Reads the plain-text extract of an es.wiktionary page: `== language ==`,
  /// a heading per part of speech and numbered senses under it. The Spanish
  /// section goes first; other languages keep their name as a label.
  @visibleForTesting
  static List<DictionaryMeaning> parseSpanishExtract(String extract) {
    final spanish = <DictionaryMeaning>[];
    final others = <DictionaryMeaning>[];
    String? language;
    String? part;
    var definitions = <DictionaryDefinition>[];
    var synonyms = <String>[];
    var text = <String>[];
    var notes = <String>[];
    String? topic;
    var open = false;

    void closeSense() {
      if (open && text.isNotEmpty) {
        var definition = text.join(' ');
        if (topic != null) definition = '($topic) $definition';
        if (notes.isNotEmpty) definition = '$definition [${notes.join('; ')}]';
        definitions.add(DictionaryDefinition(definition, null));
      }
      open = false;
      text = [];
      notes = [];
      topic = null;
    }

    void closePart() {
      closeSense();
      if (part != null && definitions.isNotEmpty) {
        final isSpanish = language == 'Español';
        (isSpanish ? spanish : others).add(DictionaryMeaning(
            part!, definitions, synonyms.toSet().take(8).toList(),
            language: isSpanish ? null : language));
      }
      part = null;
      definitions = [];
      synonyms = [];
    }

    for (final raw in extract.split('\n')) {
      final line = raw.trim();
      if (line.isEmpty) continue;
      final heading = _heading.firstMatch(line);
      if (heading != null) {
        closePart();
        final title = heading.group(2)!;
        if (heading.group(1)!.length == 2) {
          language = title;
        } else if (!_notWords.any(title.startsWith)) {
          part = title;
        }
        continue;
      }
      if (part == null) continue;
      final sense = _sense.firstMatch(line);
      if (sense != null) {
        closeSense();
        open = true;
        topic = sense.group(1);
        continue;
      }
      if (!open) continue;
      final detail = _detail.firstMatch(line);
      if (detail == null) {
        text.add(line);
        continue;
      }
      final label = detail.group(1)!;
      final value = detail.group(2)!.replaceFirst(RegExp(r'\.$'), '');
      if (label == 'Uso' || label == 'Ámbito') {
        if (value.isNotEmpty) notes.add(value);
      } else if (label.startsWith('Sinónimo')) {
        synonyms.addAll(value
            .split(RegExp(r'[,;]'))
            .map((s) => s.trim())
            .where((s) => s.isNotEmpty));
      }
    }
    closePart();
    return [...spanish, ...others];
  }

  static Future<DictionaryResult> _fetch(String word) async {
    try {
      final resp = await http.get(
        Uri.parse(
            'https://en.wiktionary.org/api/rest_v1/page/definition/${Uri.encodeComponent(word)}'),
        headers: const {'User-Agent': 'Karbook audiobook app'},
      ).timeout(const Duration(seconds: 8));
      if (resp.statusCode == 404) {
        return DictionaryResult(DictionaryStatus.notFound, word);
      }
      if (resp.statusCode != 200) {
        return DictionaryResult(DictionaryStatus.error, word);
      }
      final data = jsonDecode(resp.body);
      if (data is! Map<String, dynamic> || data.isEmpty) {
        return DictionaryResult(DictionaryStatus.notFound, word);
      }

      // English section first, other languages after in response order.
      final keys = [
        if (data.containsKey('en')) 'en',
        ...data.keys.where((k) => k != 'en'),
      ];
      final meanings = <DictionaryMeaning>[];
      for (final key in keys) {
        final section = data[key];
        if (section is! List) continue;
        for (final entry in section.whereType<Map<String, dynamic>>()) {
          final language = (entry['language'] as String?)?.trim();
          final defs = <DictionaryDefinition>[];
          for (final d in (entry['definitions'] as List<dynamic>? ?? const [])
              .whereType<Map<String, dynamic>>()) {
            final text = _stripHtml((d['definition'] as String?) ?? '');
            if (text.isEmpty) continue;
            String? example;
            final parsed = (d['parsedExamples'] as List<dynamic>? ?? const [])
                .whereType<Map<String, dynamic>>();
            for (final p in parsed) {
              final e = _stripHtml((p['example'] as String?) ?? '');
              if (e.isNotEmpty) {
                example = e;
                break;
              }
            }
            example ??= (d['examples'] as List<dynamic>? ?? const [])
                .whereType<String>()
                .map(_stripHtml)
                .where((e) => e.isNotEmpty)
                .firstOrNull;
            defs.add(DictionaryDefinition(text, example));
          }
          if (defs.isEmpty) continue;
          meanings.add(DictionaryMeaning(
              (entry['partOfSpeech'] as String?) ?? '', defs, const [],
              language: language));
        }
      }
      if (meanings.isEmpty) {
        return DictionaryResult(DictionaryStatus.notFound, word);
      }
      return DictionaryResult(DictionaryStatus.found, word,
          meanings: meanings);
    } catch (e) {
      debugPrint('[Dictionary] lookup failed for "$word": $e');
      return DictionaryResult(DictionaryStatus.error, word);
    }
  }

  static String _stripHtml(String s) => s
      .replaceAll(RegExp(r'<[^>]*>'), '')
      .replaceAll('&amp;', '&')
      .replaceAll('&lt;', '<')
      .replaceAll('&gt;', '>')
      .replaceAll('&#39;', "'")
      .replaceAll('&quot;', '"')
      .replaceAll('&nbsp;', ' ')
      .trim();
}
