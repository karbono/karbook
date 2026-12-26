import 'package:absorb/services/home_cache.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const saved =
      '{"libraryId":"1","sections":[{"id":"discover","entities":[{"id":"7"}]},{"id":"bad"},3]}';

  test('returns the saved shelves of the same library', () {
    final out = HomeCache.decode(saved, '1');
    expect(out.length, 1);
    expect((out.single as Map)['id'], 'discover');
  });

  test('ignores another library and broken data', () {
    expect(HomeCache.decode(saved, '2'), isEmpty);
    expect(HomeCache.decode('{', '1'), isEmpty);
    expect(HomeCache.decode(null, '1'), isEmpty);
    expect(HomeCache.decode('[]', '1'), isEmpty);
  });
}
