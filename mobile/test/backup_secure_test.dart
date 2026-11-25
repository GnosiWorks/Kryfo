import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/backup.dart';

void main() {
  test('carried keys are written and the rest removed', () {
    final plan = identitySecurePlan({
      'my_handle': 'wren',
      'fc_counter': '3',
      'something_else': 'x',
    });
    expect(plan.write, {'my_handle': 'wren', 'fc_counter': '3'});
    expect(plan.remove, [
      'my_handle_bio',
      'my_handle_listed',
      'my_handle_name',
      'peer_fc',
      'peer_fc_swept',
      'pair_read',
      'my_avatar',
    ]);
  });

  test('an older backup removes all carried keys', () {
    final plan = identitySecurePlan(null);
    expect(plan.write, isEmpty);
    expect(plan.remove, kIdentitySecureKeys);
  });

  test('treats an empty value as missing', () {
    final plan = identitySecurePlan({'my_handle': ''});
    expect(plan.write, isEmpty);
    expect(plan.remove, contains('my_handle'));
  });

  test('a file from before a reset on this phone: the counter goes past the '
      'phone\'s, and an invite reset is owed; none otherwise', () {
    expect(counterAfterRestore(before: '5', file: '3'), 6);
    expect(counterAfterRestore(before: '2', file: null), 3);
    expect(counterAfterRestore(before: '3', file: '3'), isNull);
    expect(counterAfterRestore(before: '3', file: '4'), isNull);
    expect(counterAfterRestore(before: null, file: '4'), isNull);
    expect(counterAfterRestore(before: 'x', file: '1'), isNull);
    expect(kKeptForSameIdentity, isNot(contains('fc_counter')));
    expect(kKeptCountForSameIdentity, 'fc_counter');
  });
}
