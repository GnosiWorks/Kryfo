// SPDX-License-Identifier: GPL-3.0-or-later
// the app-wide block: the flag, the recents picture and what assistants
// read, all from one switch kept in the secure store. it survives a
// restart, the decoy sees the same, and a chat's own block stays on top
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_secure_storage/test/test_flutter_secure_storage_platform.dart';
import 'package:flutter_secure_storage_platform_interface/flutter_secure_storage_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/lock_state.dart';
import 'package:kryfo/main.dart' show AppState, AppStateScreen, kBlockAiKey;
import 'package:kryfo/router.dart';

import 'arrival_fakes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // every window call in order, as method=on
  late List<String> told;
  var refuseAi = 0;

  setUp(() {
    told = [];
    refuseAi = 0;
    lockState.openForTest();
    FlutterSecureStorage.setMockInitialValues({});
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(const MethodChannel('halo/platform'), (
          call,
        ) async {
          final on = (call.arguments as Map?)?['on'];
          told.add('${call.method}=$on');
          if (call.method == 'setBlockAi' && refuseAi > 0) {
            refuseAi--;
            throw PlatformException(code: 'refused');
          }
          return null;
        });
  });

  tearDown(() {
    lockState.inDecoy = false;
    lockState.openForTest();
  });

  Future<AppState> make() async {
    final router = VaultRouter(ArrivalStore(), ArrivalSeal());
    await router.load();
    return AppState(io: ArrivalIo(), router: router);
  }

  Iterable<String> of(String method) =>
      told.where((t) => t.startsWith('$method='));

  test('off by default: nothing blocked, nothing kept', () async {
    final app = await make();
    await app.loadScreenSecure();
    expect(app.blockAiOn, isFalse);
    expect(app.windowSecure, isFalse);
    expect(told, [
      'setSecure=false',
      'setBlockAi=false',
      'setRecentsHidden=false',
    ]);
    expect(await const FlutterSecureStorage().read(key: kBlockAiKey), isNull);
  });

  test('on: kept first, then the flag, then the assist steps', () async {
    final app = await make();
    await app.loadScreenSecure();
    told.clear();
    expect(await app.setBlockAi(true), isTrue);
    expect(app.blockAiOn, isTrue);
    expect(app.windowSecure, isTrue);
    expect(await const FlutterSecureStorage().read(key: kBlockAiKey), 'true');
    expect(told, ['setSecure=true', 'setBlockAi=true']);
    // native keeps the recents picture out while the flag is held
    told.clear();
    expect(await app.setBlockAi(false), isTrue);
    expect(told, ['setSecure=false', 'setBlockAi=false']);
    expect(await const FlutterSecureStorage().read(key: kBlockAiKey), 'false');
  });

  test('a restart reads it before the lock can move the window', () async {
    FlutterSecureStorage.setMockInitialValues({kBlockAiKey: 'true'});
    final app = await make();
    await app.loadScreenSecure();
    expect(app.blockAiOn, isTrue);
    expect(told.first, 'setSecure=true');
    expect(of('setSecure'), ['setSecure=true']);
    expect(of('setBlockAi'), ['setBlockAi=true']);
    // the lock moving after never lets go of it
    await lockState.disable();
    await Future<void>.delayed(Duration.zero);
    expect(of('setSecure'), ['setSecure=true']);
  });

  test('a store that will not say keeps the window covered', () async {
    final app = await make();
    FlutterSecureStoragePlatform.instance = _Stuck();
    await app.loadScreenSecure();
    expect(app.blockAiOn, isTrue);
    expect(of('setSecure'), ['setSecure=true']);
    // and a switch the store refuses changes nothing
    expect(await app.setBlockAi(false), isFalse);
    expect(app.blockAiOn, isTrue);
  });

  test('a chat\'s own block stays on top of it', () async {
    final app = await make();
    await app.loadScreenSecure();
    await app.setBlockAi(true);
    await app.forceSecure(true);
    // the switch off while the chat is open: the chat keeps the flag
    await app.setBlockAi(false);
    expect(app.windowSecure, isTrue);
    expect(of('setSecure').last, 'setSecure=true');
    expect(of('setBlockAi').last, 'setBlockAi=false');
    await app.forceSecure(false);
    expect(of('setSecure').last, 'setSecure=false');
    // and on again, a chat closing never lets go of the switch's flag
    await app.setBlockAi(true);
    await app.forceSecure(true);
    await app.forceSecure(false);
    expect(app.windowSecure, isTrue);
    expect(of('setSecure').last, 'setSecure=true');
  });

  test('the decoy reads and keeps the same switch', () async {
    FlutterSecureStorage.setMockInitialValues({kBlockAiKey: 'true'});
    lockState.openForTest(enabled: true);
    lockState.inDecoy = true;
    final app = await make();
    await app.loadScreenSecure();
    expect(app.blockAiOn, isTrue);
    expect(of('setSecure').last, 'setSecure=true');
    expect(of('setBlockAi').last, 'setBlockAi=true');
    await app.setBlockAi(false);
    // one key for the phone, never one per session
    final all = await const FlutterSecureStorage().readAll();
    expect(all.keys.where((k) => k.contains('blockai')), [kBlockAiKey]);
    expect(all[kBlockAiKey], 'false');
  });

  test(
    'a refused assist step is asked once more, then at the next change',
    () async {
      final app = await make();
      await app.loadScreenSecure();
      told.clear();
      refuseAi = 1;
      await app.setBlockAi(true);
      expect(of('setBlockAi'), ['setBlockAi=true', 'setBlockAi=true']);
      told.clear();
      refuseAi = 2;
      await app.setBlockAi(false);
      expect(of('setBlockAi'), ['setBlockAi=false', 'setBlockAi=false']);
      // never taken as done: the next change of anything sends it again
      told.clear();
      await app.forceSecure(true);
      expect(of('setBlockAi'), ['setBlockAi=false']);
    },
  );

  test('a new screen on the engine hears it again', () async {
    final app = await make();
    await app.loadScreenSecure();
    await app.setBlockAi(true);
    told.clear();
    await app.windowAttached();
    expect(of('setSecure'), ['setSecure=true']);
    expect(of('setBlockAi'), ['setBlockAi=true']);
  });
}

// a key store that answers nothing
class _Stuck extends TestFlutterSecureStoragePlatform {
  _Stuck() : super({});
  @override
  Future<String?> read({
    required String key,
    required Map<String, String> options,
  }) async => throw PlatformException(code: 'stuck');
  @override
  Future<void> write({
    required String key,
    required String value,
    required Map<String, String> options,
  }) async => throw PlatformException(code: 'stuck');
}
