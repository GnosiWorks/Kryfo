// SPDX-License-Identifier: GPL-3.0-or-later
// the first start check shows only on a fresh copy a person put on the phone
// from a browser, files or bluetooth: never for a store, adb, an onboarded
// copy or one already answered
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/share_offline/receiver_check_screen.dart';
import 'package:kryfo/share_offline/share_api.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'share_offline_fakes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const ch = MethodChannel('halo/platform');

  Future<ReceiverCheck> decide({
    String? initiator,
    String? installer,
    bool onboarded = false,
    Map<String, Object> prefs = const {},
    String cert = kReleaseCert,
  }) async {
    SharedPreferences.setMockInitialValues(prefs);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(ch, (call) async {
          if (call.method == 'installSource') {
            return {'initiator': initiator, 'installer': installer};
          }
          return null;
        });
    sharePlatform = FakeSharePlatform()..own = ownApk(cert: cert);
    shareServer = FakeShareServer();
    resetReceiverCheck();
    await decideReceiverCheck(onboarded: onboarded);
    return receiverCheck.value;
  }

  test('a copy from a browser or files shows the check', () async {
    expect(await decide(initiator: 'com.android.chrome'), ReceiverCheck.show);
    expect(receiverWords!.words, kReleaseWords);
    expect(receiverWords!.kryfo, isTrue);
    expect(
      await decide(installer: 'com.google.android.packageinstaller'),
      ReceiverCheck.show,
    );
  });

  test('stores, adb, onboarded and answered copies skip it', () async {
    expect(await decide(initiator: 'org.fdroid.fdroid'), ReceiverCheck.skip);
    expect(await decide(initiator: 'com.android.vending'), ReceiverCheck.skip);
    expect(await decide(initiator: 'dev.imranr.obtainium'), ReceiverCheck.skip);
    expect(await decide(initiator: 'com.android.shell'), ReceiverCheck.skip);
    expect(await decide(), ReceiverCheck.skip);
    expect(
      await decide(initiator: 'com.android.chrome', onboarded: true),
      ReceiverCheck.skip,
    );
    expect(
      await decide(
        initiator: 'com.android.chrome',
        prefs: {'share_check_answered': true},
      ),
      ReceiverCheck.skip,
    );
  });

  test('answering once is for good', () async {
    expect(await decide(initiator: 'com.android.chrome'), ReceiverCheck.show);
    await receiverCheckDone();
    expect(receiverCheck.value, ReceiverCheck.skip);
    final p = await SharedPreferences.getInstance();
    expect(p.getBool('share_check_answered'), isTrue);
  });
}
