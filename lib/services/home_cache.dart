import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'scoped_prefs.dart';

/// The last Home shelves seen, so a start paints them while the server
/// answers. One library per account: the one that was last loaded.
class HomeCache {
  static const _key = 'cached_home';

  static Future<void> save(String libraryId, List<dynamic> sections) async {
    // Shelves that failed to load are missing from a partial answer, so the
    // last whole one stays.
    if (sections.any((s) => s is Map && s['partial'] == true)) return;
    try {
      await ScopedPrefs.setString(
          _key, jsonEncode({'libraryId': libraryId, 'sections': sections}));
    } catch (e) {
      debugPrint('[HomeCache] Failed to save: $e');
    }
  }

  static Future<List<dynamic>> load(String libraryId) async {
    try {
      return decode(await ScopedPrefs.getString(_key), libraryId);
    } catch (e) {
      debugPrint('[HomeCache] Failed to load: $e');
      return [];
    }
  }

  @visibleForTesting
  static List<dynamic> decode(String? value, String libraryId) {
    if (value == null || value.isEmpty) return [];
    try {
      final data = jsonDecode(value);
      if (data is! Map || data['libraryId'] != libraryId) return [];
      final sections = data['sections'];
      if (sections is! List) return [];
      return [
        for (final s in sections)
          if (s is Map<String, dynamic> && s['entities'] is List) s,
      ];
    } catch (_) {
      return [];
    }
  }
}
