// SPDX-License-Identifier: GPL-3.0-or-later
// the app-wide block: the flag, the recents picture and what assistants
// read, all from one switch kept in the secure store. it survives a
// restart, the decoy sees the same, and a chat's own block stays on top
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_secure_storage/test/test_flutter_secure_storage_platform.dart';
import 'package:flutter_secure_storage_platform_interface/flutter_secure_storage_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/desktop/desktop_mode.dart';
import 'package:kryfo/lock_state.dart';
import 'package:kryfo/main.dart' show AppState, AppStateScreen, kBlockAssistKey;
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
          if (call.method == 'setBlockAssist' && refuseAi > 0) {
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
    expect(app.blockAssistOn, isFalse);
    expect(app.windowSecure, isFalse);
    expect(told, [
      'setSecure=false',
      'setBlockAssist=false',
      'setRecentsHidden=false',
    ]);
    expect(await const FlutterSecureStorage().read(key: kBlockAssistKey), isNull);
  });

  test('on: kept first, then the flag, then the assist steps', () async {
    final app = await make();
    await app.loadScreenSecure();
    told.clear();
    expect(await app.setBlockAssist(true), isTrue);
    expect(app.blockAssistOn, isTrue);
    expect(app.windowSecure, isTrue);
    expect(await const FlutterSecureStorage().read(key: kBlockAssistKey), 'true');
    expect(told, ['setSecure=true', 'setBlockAssist=true']);
    // native keeps the recents picture out while the flag is held
    told.clear();
    expect(await app.setBlockAssist(false), isTrue);
    expect(told, ['setSecure=false', 'setBlockAssist=false']);
    expect(await const FlutterSecureStorage().read(key: kBlockAssistKey), 'false');
  });

  test('a restart reads it before the lock can move the window', () async {
    FlutterSecureStorage.setMockInitialValues({kBlockAssistKey: 'true'});
    final app = await make();
    await app.loadScreenSecure();
    expect(app.blockAssistOn, isTrue);
    expect(told.first, 'setSecure=true');
    expect(of('setSecure'), ['setSecure=true']);
    expect(of('setBlockAssist'), ['setBlockAssist=true']);
    // the lock moving after never lets go of it
    await lockState.disable();
    await Future<void>.delayed(Duration.zero);
    expect(of('setSecure'), ['setSecure=true']);
  });

  test('a store that will not say keeps the window covered', () async {
    final app = await make();
    FlutterSecureStoragePlatform.instance = _Stuck();
    await app.loadScreenSecure();
    expect(app.blockAssistOn, isTrue);
    expect(of('setSecure'), ['setSecure=true']);
    // and a switch the store refuses changes nothing
    expect(await app.setBlockAssist(false), isFalse);
    expect(app.blockAssistOn, isTrue);
  });

  test('a chat\'s own block stays on top of it', () async {
    final app = await make();
    await app.loadScreenSecure();
    await app.setBlockAssist(true);
    await app.forceSecure(true);
    // the switch off while the chat is open: the chat keeps the flag
    await app.setBlockAssist(false);
    expect(app.windowSecure, isTrue);
    expect(of('setSecure').last, 'setSecure=true');
    expect(of('setBlockAssist').last, 'setBlockAssist=false');
    await app.forceSecure(false);
    expect(of('setSecure').last, 'setSecure=false');
    // and on again, a chat closing never lets go of the switch's flag
    await app.setBlockAssist(true);
    await app.forceSecure(true);
    await app.forceSecure(false);
    expect(app.windowSecure, isTrue);
    expect(of('setSecure').last, 'setSecure=true');
  });

  test('the decoy reads and keeps the same switch', () async {
    FlutterSecureStorage.setMockInitialValues({kBlockAssistKey: 'true'});
    lockState.openForTest(enabled: true);
    lockState.inDecoy = true;
    final app = await make();
    await app.loadScreenSecure();
    expect(app.blockAssistOn, isTrue);
    expect(of('setSecure').last, 'setSecure=true');
    expect(of('setBlockAssist').last, 'setBlockAssist=true');
    await app.setBlockAssist(false);
    // one key for the phone, never one per session
    final all = await const FlutterSecureStorage().readAll();
    expect(all.keys.where((k) => k.contains('blockassist')), [kBlockAssistKey]);
    expect(all[kBlockAssistKey], 'false');
  });

  test(
    'a refused assist step is asked once more, then at the next change',
    () async {
      final app = await make();
      await app.loadScreenSecure();
      told.clear();
      refuseAi = 1;
      await app.setBlockAssist(true);
      expect(of('setBlockAssist'), ['setBlockAssist=true', 'setBlockAssist=true']);
      told.clear();
      refuseAi = 2;
      await app.setBlockAssist(false);
      expect(of('setBlockAssist'), ['setBlockAssist=false', 'setBlockAssist=false']);
      // never taken as done: the next change of anything sends it again
      told.clear();
      await app.forceSecure(true);
      expect(of('setBlockAssist'), ['setBlockAssist=false']);
    },
  );

  test('a new screen on the engine hears it again', () async {
    final app = await make();
    await app.loadScreenSecure();
    await app.setBlockAssist(true);
    told.clear();
    await app.windowAttached();
    expect(of('setSecure'), ['setSecure=true']);
    expect(of('setBlockAssist'), ['setBlockAssist=true']);
  });

  group('windows 11 starts with it on', () {
    // the runner's build, as faked here; how often it was asked
    var build = 0;
    var asked = 0;
    late Future<int> Function() wasBuild;

    setUp(() {
      build = 0;
      asked = 0;
      wasBuild = deskWindowsBuild;
      deskWindowsBuild = () async {
        asked++;
        return build;
      };
      onDesktop = true;
      blockAssistWindowsForTest = true;
    });

    tearDown(() {
      deskWindowsBuild = wasBuild;
      onDesktop = false;
      blockAssistWindowsForTest = null;
    });

    test('the default by build: on from 22000', () {
      for (final (b, on) in [
        (0, false),
        (19041, false),
        (19045, false),
        (21999, false),
        (22000, true),
        (22631, true),
        (26100, true),
      ]) {
        expect(blockAssistByDefault(windows: true, build: b), on, reason: '$b');
        expect(blockAssistByDefault(windows: false, build: b), isFalse);
      }
    });

    test('never touched on windows 11: on, and nothing written', () async {
      build = 26100;
      final app = await make();
      await app.loadScreenSecure();
      expect(app.blockAssistOn, isTrue);
      expect(of('setBlockAssist'), ['setBlockAssist=true']);
      expect(await const FlutterSecureStorage().read(key: kBlockAssistKey), isNull);
    });

    test('never touched on windows 10: off', () async {
      build = 19045;
      final app = await make();
      await app.loadScreenSecure();
      expect(app.blockAssistOn, isFalse);
      expect(of('setBlockAssist'), ['setBlockAssist=false']);
    });

    test('a runner that will not say the build: off', () async {
      deskWindowsBuild = () async => 0;
      final app = await make();
      await app.loadScreenSecure();
      expect(app.blockAssistOn, isFalse);
    });

    test('the person\'s choice wins both ways', () async {
      build = 26100;
      FlutterSecureStorage.setMockInitialValues({kBlockAssistKey: 'false'});
      var app = await make();
      await app.loadScreenSecure();
      expect(app.blockAssistOn, isFalse);
      expect(asked, 0);
      build = 19045;
      FlutterSecureStorage.setMockInitialValues({kBlockAssistKey: 'true'});
      app = await make();
      await app.loadScreenSecure();
      expect(app.blockAssistOn, isTrue);
      expect(asked, 0);
    });

    test('turned off on windows 11 stays off after a restart', () async {
      build = 22000;
      var app = await make();
      await app.loadScreenSecure();
      expect(app.blockAssistOn, isTrue);
      expect(await app.setBlockAssist(false), isTrue);
      expect(
        await const FlutterSecureStorage().read(key: kBlockAssistKey),
        'false',
      );
      app = await make();
      await app.loadScreenSecure();
      expect(app.blockAssistOn, isFalse);
    });

    test('linux and phones: off whatever the build', () async {
      build = 26100;
      blockAssistWindowsForTest = false;
      var app = await make();
      await app.loadScreenSecure();
      expect(app.blockAssistOn, isFalse);
      blockAssistWindowsForTest = true;
      onDesktop = false;
      app = await make();
      await app.loadScreenSecure();
      expect(app.blockAssistOn, isFalse);
      expect(asked, 0);
    });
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
