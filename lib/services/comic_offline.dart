import 'dart:convert';
import 'dart:io';

/// Comic pages the server unpacked (CBR, CB7), kept in a folder so they open
/// without it. The manifest is written last: without it the set isn't whole.
class ComicOfflinePages {
  final List<String> paths;
  final String? version;
  const ComicOfflinePages(this.paths, this.version);
}

String _name(int i) => '${i.toString().padLeft(5, '0')}.page';

Map<String, dynamic>? _json(File f) {
  try {
    final j = jsonDecode(f.readAsStringSync());
    return j is Map<String, dynamic> ? j : null;
  } catch (_) {
    return null;
  }
}

/// The pages of [fileId] in [dir], or null unless every one is there.
ComicOfflinePages? readComicPages(Directory dir, String fileId) {
  final m = _json(File('${dir.path}/manifest.json'));
  final count = m?['count'];
  if (m == null || m['fileId'] != fileId || count is! int || count <= 0) return null;
  final paths = [for (var i = 0; i < count; i++) '${dir.path}/${_name(i)}'];
  for (final p in paths) {
    final f = File(p);
    if (!f.existsSync() || f.lengthSync() == 0) return null;
  }
  return ComicOfflinePages(paths, m['version'] as String?);
}

/// Fetches [count] pages into [dir], carrying on from an interrupted attempt
/// at the same copy. Stops, leaving nothing, once [cancelled] answers true.
Future<void> writeComicPages(
  Directory dir, {
  required String fileId,
  required String? version,
  required int count,
  required Future<List<int>> Function(int index) page,
  required bool Function() cancelled,
}) async {
  if (count <= 0 || cancelled()) return;
  final source = File('${dir.path}/source.json');
  final want = jsonEncode({'fileId': fileId, 'version': version, 'count': count});
  if (dir.existsSync() && (!source.existsSync() || source.readAsStringSync() != want)) {
    dir.deleteSync(recursive: true);
  }
  dir.createSync(recursive: true);
  source.writeAsStringSync(want);
  for (var i = 0; i < count; i++) {
    final out = File('${dir.path}/${_name(i)}');
    if (out.existsSync() && out.lengthSync() > 0) continue;
    final bytes = await page(i);
    // Checked with nothing awaited before the write, so a removed download
    // can't be brought back by a page that was on its way.
    if (cancelled()) return;
    if (bytes.isEmpty) throw const FormatException('Empty comic page');
    final part = File('${out.path}.part')..writeAsBytesSync(bytes);
    part.renameSync(out.path);
  }
  if (!cancelled()) File('${dir.path}/manifest.json').writeAsStringSync(want);
}

int comicPagesBytes(Directory dir) {
  try {
    if (!dir.existsSync()) return 0;
    return dir.listSync().whereType<File>().fold(0, (sum, f) => sum + f.lengthSync());
  } catch (_) {
    return 0;
  }
}
