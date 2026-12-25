import 'package:absorb/services/update_policy.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const feed = 'https://updates.example.org/apk/absorb/version.json';

  test('accepts a file from the feed server', () {
    expect(isFeedDownloadUrl('https://updates.example.org/apk/absorb/a.apk', feed), isTrue);
  });

  test('rejects another host, port or plain HTTP', () {
    expect(isFeedDownloadUrl('https://example.org/a.apk', feed), isFalse);
    expect(isFeedDownloadUrl('http://updates.example.org/a.apk', feed), isFalse);
    expect(isFeedDownloadUrl('https://updates.example.org:8443/a.apk', feed), isFalse);
    expect(isFeedDownloadUrl('a.apk', feed), isFalse);
  });
}
