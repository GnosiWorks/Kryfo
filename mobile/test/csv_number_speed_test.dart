// SPDX-License-Identifier: GPL-3.0-or-later
// a column of long digit runs that end in a letter is read in a blink, not
// a backtrack per cell
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/csv_read.dart';

void main() {
  test('long digit cells that are not numbers read fast', () {
    final cell = '${'1' * (kCsvCellMost - 1)}a';
    final row = List.filled(40, cell).join(',');
    final text = List.filled(25, row).join('\n');
    final sw = Stopwatch()..start();
    final t = readCsv(text);
    sw.stop();
    expect(t.numeric.every((n) => !n), isTrue);
    expect(sw.elapsed, lessThan(const Duration(seconds: 3)));
  });

  test('what reads as a number stays the same', () {
    List<bool> numeric(String col) => readCsv('a,b\n$col,x\n$col,y').numeric;
    for (final v in ['1', '"1,234.5"', '-12%', '+3', '"1 000"', '.5', '"7"']) {
      expect(numeric(v).first, isTrue, reason: v);
    }
    for (final v in ['12a', '.', '%', '-', 'x1', '1%%', '--1']) {
      expect(numeric(v).first, isFalse, reason: v);
    }
  });
}
