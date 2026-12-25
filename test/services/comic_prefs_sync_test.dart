import 'dart:async';

import 'package:absorb/services/api_service.dart';
import 'package:absorb/services/comic_prefs.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Api extends ApiService {
  _Api() : super(baseUrl: '', token: '');

  final answer = Completer<Map<String, dynamic>?>();
  final asked = Completer<void>();

  @override
  Future<Map<String, dynamic>?> comicReaderDefaults() async => const {};

  @override
  Future<Map<String, dynamic>?> comicReaderSettings(String fileId) {
    asked.complete();
    return answer.future;
  }

  @override
  Future<bool> saveComicReaderSettings(String fileId, Map<String, String> settings) async => true;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('an answer older than a change does not undo it', () async {
    final api = _Api();
    final store = ComicPrefsStore('b', server: api, fileId: '1');
    await store.load();
    final sync = store.sync();
    await api.asked.future;
    await store.setForBook(ComicSettings.rtlValue(true));
    api.answer.complete(ComicSettings.rtlValue(false));
    await sync;
    expect(store.settings.rtl, isTrue);
  });

  test('with no change the server wins', () async {
    final api = _Api();
    final store = ComicPrefsStore('b', server: api, fileId: '1');
    await store.load();
    api.answer.complete(ComicSettings.rtlValue(true));
    await store.sync();
    expect(store.settings.rtl, isTrue);
  });
}
