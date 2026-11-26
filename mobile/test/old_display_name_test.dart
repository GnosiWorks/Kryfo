// SPDX-License-Identifier: GPL-3.0-or-later
// the name typed for oneself in 0.2 goes once at a start, and only it
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/old_display_name.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('the old name goes, the rest stays, and it is asked once', () async {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({
      'display_name': 'Jonas',
      'my_handle': 'wren_k',
    });
    const st = FlutterSecureStorage();
    await dropOldDisplayName(st);
    expect(await st.read(key: 'display_name'), isNull);
    expect(await st.read(key: 'my_handle'), 'wren_k');
    final p = await SharedPreferences.getInstance();
    expect(p.getBool(kOldDisplayNameGone), isTrue);
    // a later start does not touch the store again
    await st.write(key: 'display_name', value: 'again');
    await dropOldDisplayName(st);
    expect(await st.read(key: 'display_name'), 'again');
  });
}
