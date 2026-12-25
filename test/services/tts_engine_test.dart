import 'package:absorb/services/tts_reader.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('flutter_tts');

  test('a completion that arrives before the sentence is taken is ignored', () async {
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    Future<void> complete() => messenger.handlePlatformMessage(
        channel.name, channel.codec.encodeMethodCall(const MethodCall('speak.onComplete')), (_) {});
    messenger.setMockMethodCallHandler(channel, (call) async {
      // The one of a sentence stopped just before.
      if (call.method == 'speak') await complete();
      return 1;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

    bool? said;
    final speaking = DeviceTtsEngine().speak('hola').then((v) => said = v);
    await pumpEventQueue();
    expect(said, isNull);
    await complete();
    await speaking;
    expect(said, isTrue);
  });
}
