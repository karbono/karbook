import 'dart:convert';

import 'api_service.dart';
import 'scoped_prefs.dart';

/// How a comic is shown: preferences, the pairing of pages into spreads, and
/// their storage. Values are kept in BookOrbit's own words (fitMode,
/// scrollMode...), so what is saved here is what the server is sent.
enum ComicMode { paged, webtoon }

enum ComicFit { page, width, height, original }

const _allowed = <String, Set<String>>{
  'fitMode': {'fit-page', 'fit-width', 'fit-height', 'actual'},
  'viewMode': {'single', 'two-page'},
  'scrollMode': {'paginated', 'infinite', 'long-strip'},
  'direction': {'ltr', 'rtl'},
  'spreadAlignment': {'normal', 'shifted'},
};

const _fitNames = {
  ComicFit.page: 'fit-page',
  ComicFit.width: 'fit-width',
  ComicFit.height: 'fit-height',
  ComicFit.original: 'actual',
};

/// The keys and values of [raw] this reader understands; anything else (a
/// corrupt entry, a setting it has no use for) is dropped.
Map<String, String> comicCleanValues(Object? raw) {
  if (raw is! Map) return {};
  return {
    for (final e in _allowed.entries)
      if (raw[e.key] is String && e.value.contains(raw[e.key])) e.key: raw[e.key] as String,
  };
}

class ComicSettings {
  final ComicMode mode;
  final ComicFit fit;
  final bool rtl;
  final bool doublePage;

  /// Pairs start one page later: the second page stands alone too.
  final bool shift;

  const ComicSettings({
    this.mode = ComicMode.paged,
    this.fit = ComicFit.page,
    this.rtl = false,
    this.doublePage = false,
    this.shift = false,
  });

  /// Later layers win.
  factory ComicSettings.fromLayers(Iterable<Map<String, String>> layers) {
    final v = <String, String>{for (final l in layers) ...comicCleanValues(l)};
    return ComicSettings(
      mode: v['scrollMode'] == null || v['scrollMode'] == 'paginated' ? ComicMode.paged : ComicMode.webtoon,
      fit: _fitNames.entries.where((e) => e.value == v['fitMode']).firstOrNull?.key ?? ComicFit.page,
      rtl: v['direction'] == 'rtl',
      doublePage: v['viewMode'] == 'two-page',
      shift: v['spreadAlignment'] == 'shifted',
    );
  }

  static Map<String, String> modeValue(ComicMode m) =>
      {'scrollMode': m == ComicMode.webtoon ? 'long-strip' : 'paginated'};
  static Map<String, String> fitValue(ComicFit f) => {'fitMode': _fitNames[f]!};
  static Map<String, String> rtlValue(bool rtl) => {'direction': rtl ? 'rtl' : 'ltr'};
  static Map<String, String> doubleValue(bool on) => {'viewMode': on ? 'two-page' : 'single'};
  static Map<String, String> shiftValue(bool on) => {'spreadAlignment': on ? 'shifted' : 'normal'};

  Map<String, String> get values => {
        ...modeValue(mode),
        ...fitValue(fit),
        ...rtlValue(rtl),
        ...doubleValue(doublePage),
        ...shiftValue(shift),
      };
}

/// Page indexes (from 0, in reading order) shown together. Double: the cover
/// stands alone and the rest go in pairs; [shift] leaves the second page alone
/// too, for scans whose pairs come out one off.
List<List<int>> comicSpreads(int count, {bool doublePage = false, bool shift = false}) {
  if (count <= 0) return const [];
  if (!doublePage) return [for (var i = 0; i < count; i++) [i]];
  final out = <List<int>>[
    [0],
    if (shift && count > 1) [1],
  ];
  for (var i = shift ? 2 : 1; i < count; i += 2) {
    out.add([i, if (i + 1 < count) i + 1]);
  }
  return out;
}

/// The spread holding page [index], clamped to the book.
int comicSpreadOf(List<List<int>> spreads, int index) {
  for (var i = 0; i < spreads.length; i++) {
    if (index <= spreads[i].last) return i;
  }
  return spreads.isEmpty ? 0 : spreads.length - 1;
}

/// One stored set of preferences (the defaults, or one book's): the values,
/// which of them the server has not been told, and whether the server's copy
/// is waiting to be removed.
class ComicPrefLayer {
  final Map<String, String> values;
  final Set<String> dirty;
  bool reset;

  ComicPrefLayer({Map<String, String>? values, Set<String>? dirty, this.reset = false})
      : values = values ?? {},
        dirty = dirty ?? {};

  factory ComicPrefLayer.decode(String? raw) {
    try {
      final j = jsonDecode(raw ?? '') as Map;
      final values = comicCleanValues(j['values']);
      final dirty = j['dirty'] is List ? (j['dirty'] as List).whereType<String>().toSet() : <String>{};
      return ComicPrefLayer(values: values, dirty: dirty..retainAll(values.keys), reset: j['reset'] == true);
    } catch (_) {
      return ComicPrefLayer();
    }
  }

  String encode() => jsonEncode({'values': values, 'dirty': dirty.toList(), 'reset': reset});

  void set(Map<String, String> changes) {
    values.addAll(changes);
    dirty.addAll(changes.keys);
  }

  void clear() {
    values.clear();
    dirty.clear();
    reset = true;
  }

  /// The server's values replace ours, except those it hasn't been told yet.
  void takeServer(Map<String, String> server) {
    final mine = {for (final k in dirty) k: values[k]!};
    values
      ..clear()
      ..addAll(server)
      ..addAll(mine);
  }

  Map<String, String> get pending => {for (final k in dirty) k: values[k]!};

  /// [sent] reached the server; what changed again meanwhile stays pending.
  void sent(Map<String, String> sent) {
    for (final e in sent.entries) {
      if (values[e.key] == e.value) dirty.remove(e.key);
    }
  }
}

/// The preferences in force for one book, saved on the phone and, when
/// [server] is given (a BookOrbit comic file), kept in step with it.
class ComicPrefsStore {
  final String itemId;
  final ApiService? server;
  final String? fileId;

  ComicPrefsStore(this.itemId, {this.server, this.fileId});

  static const _defaultKey = 'comic_prefs_default';
  String get _bookKey => 'comic_prefs_$itemId';
  // Where the direction was kept before the rest of the preferences.
  String get _legacyKey => 'comic_rtl_$itemId';

  ComicPrefLayer _defaults = ComicPrefLayer();
  ComicPrefLayer _book = ComicPrefLayer();
  Map<String, String> _legacy = {};
  Future<void> _pushing = Future.value();
  // Counts the changes made here, to tell a server answer that predates one.
  int _edits = 0;

  ComicSettings get settings => ComicSettings.fromLayers([_defaults.values, _legacy, _book.values]);

  Future<void> load() async {
    _defaults = ComicPrefLayer.decode(await ScopedPrefs.getString(_defaultKey));
    _book = ComicPrefLayer.decode(await ScopedPrefs.getString(_bookKey));
    final rtl = await ScopedPrefs.getBool(_legacyKey);
    _legacy = rtl == null ? {} : ComicSettings.rtlValue(rtl);
  }

  Future<void> _save() async {
    await ScopedPrefs.setString(_defaultKey, _defaults.encode());
    await ScopedPrefs.setString(_bookKey, _book.encode());
  }

  /// Sends what is pending, then takes the server's.
  Future<void> sync() async {
    final api = server;
    final file = fileId;
    if (api == null || file == null) return;
    final edits = _edits;
    await _push();
    final defaults = await api.comicReaderDefaults();
    final book = await api.comicReaderSettings(file);
    // Either answer may be older than a change made while waiting for it.
    if (edits != _edits) return;
    // Null is "couldn't ask"; empty is "none saved", which keeps the phone's.
    if (defaults != null && defaults.isNotEmpty) _defaults.takeServer(comicCleanValues(defaults));
    if (book != null && !_book.reset) _book.takeServer(comicCleanValues(book));
    await _save();
  }

  Future<void> _push() => _pushing = _pushing.then((_) async {
        final api = server;
        final file = fileId;
        if (api == null || file == null) return;
        if (_book.reset && await api.resetComicReaderSettings(file)) _book.reset = false;
        final book = _book.pending;
        if (!_book.reset && book.isNotEmpty && await api.saveComicReaderSettings(file, book)) _book.sent(book);
        final defaults = _defaults.pending;
        if (defaults.isNotEmpty && await api.saveComicReaderDefaults(defaults)) _defaults.sent(defaults);
        await _save();
      }).catchError((_) {});

  Future<void> setForBook(Map<String, String> changes) async {
    _edits++;
    _book.set(changes);
    await _save();
    await _push();
  }

  /// What is in force now becomes what every other comic starts with.
  Future<void> saveAsDefault() async {
    _edits++;
    _defaults.set(settings.values);
    await _save();
    await _push();
  }

  Future<void> resetBook() async {
    _edits++;
    _book.clear();
    _legacy = {};
    await ScopedPrefs.remove(_legacyKey);
    await _save();
    await _push();
  }
}
