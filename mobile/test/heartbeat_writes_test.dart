// SPDX-License-Identifier: GPL-3.0-or-later
// the heartbeat's record: each write rewrites the whole prefs file on a
// phone, so only what moved since the last write goes out
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/main.dart' show AppState, AppStateDelivery;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';

class _Counting extends InMemorySharedPreferencesStore {
  _Counting(super.data) : super.withData();
  final writes = <String>[];
  @override
  Future<bool> setValue(String valueType, String key, Object value) {
    writes.add(key.replaceFirst('flutter.', ''));
    return super.setValue(valueType, key, value);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _Counting store;
  setUp(() {
    final now = DateTime.now().millisecondsSinceEpoch;
    store = _Counting({
      'flutter.hb.listen': now - 5000,
      'flutter.hb.drain': now - 60000,
      'flutter.hb.gaps': <String>['1-2'],
      'flutter.hb.jobs': 3,
      'flutter.hb.jobAt': now - 600000,
    });
    SharedPreferencesStorePlatform.instance = store;
    SharedPreferences.resetStatic();
  });

  test('a job run writes the job lines alone', () async {
    final app = AppState();
    await app.loadHeartbeat();
    store.writes.clear();
    app.noteJobRun();
    await pumpEventQueue();
    expect(store.writes.toSet(), {'hb.jobs', 'hb.jobAt'});
  });

  test('a clear writes what it cleared, and again nothing more', () async {
    final app = AppState();
    await app.loadHeartbeat();
    store.writes.clear();
    await app.clearHeartbeatHistory();
    expect(store.writes.toSet(), {'hb.gaps', 'hb.jobs', 'hb.jobAt'});
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getStringList('hb.gaps'), isEmpty);
    expect(prefs.getInt('hb.jobs'), 0);
    store.writes.clear();
    await app.clearHeartbeatHistory();
    expect(store.writes, isEmpty);
  });
}
