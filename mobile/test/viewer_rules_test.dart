// SPDX-License-Identifier: GPL-3.0-or-later
// what may leave a chat from the viewer and a selection: nothing from a
// chat that blocks screenshots or a burner room, no timed message, marked
// photo or spoiler, and a hidden chat's never goes out
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/viewer_rules.dart';

void main() {
  test('an everyday chat lets a photo go', () {
    expect(mayLeave(blocking: false), isTrue);
    expect(maySaveOut(blocking: false), isTrue);
  });

  test('each rule keeps it in on its own', () {
    expect(mayLeave(blocking: true), isFalse);
    expect(mayLeave(blocking: false, room: true), isFalse);
    expect(mayLeave(blocking: false, timed: true), isFalse);
    expect(mayLeave(blocking: false, marked: true), isFalse);
    expect(mayLeave(blocking: false, spoiler: true), isFalse);
    expect(maySaveOut(blocking: false, hidden: true), isFalse);
    expect(mayLeave(blocking: false, hidden: true), isFalse);
  });

  test('a photo is saved under when it was sent, never its file name', () {
    expect(
      savedPhotoName('/m/1a2b3c.JPG', DateTime(2026, 3, 4, 5, 6, 7)),
      'Kryfo-20260304-050607.jpg',
    );
    expect(
      savedPhotoName('/m/noext', DateTime(2026, 3, 4)),
      'Kryfo-20260304-000000.jpg',
    );
  });

  test('a photo or video saved from a long press: the viewer\'s name, and '
      'each rule keeps it in', () {
    final when = DateTime(2026, 11, 16, 9, 8, 7);
    ({String path, String name})? out({
      String? media = '/m/a1.PNG',
      String? file,
      String? name,
      bool blocking = false,
      bool room = false,
      bool timed = false,
      bool marked = false,
      bool spoiler = false,
      bool hidden = false,
    }) => mediaSaveOf(
      mediaPath: media,
      filePath: file,
      fileName: name,
      when: when,
      blocking: blocking,
      room: room,
      timed: timed,
      marked: marked,
      spoiler: spoiler,
      hidden: hidden,
    );
    expect(out(), (path: '/m/a1.PNG', name: 'Kryfo-20261116-090807.png'));
    // a video kept as a file goes under its own name
    expect(out(media: null, file: '/f/v.mp4', name: 'trip.mp4'), (
      path: '/f/v.mp4',
      name: 'trip.mp4',
    ));
    expect(out(media: null), isNull);
    expect(out(blocking: true), isNull);
    expect(out(room: true), isNull);
    expect(out(timed: true), isNull);
    expect(out(marked: true), isNull);
    expect(out(spoiler: true), isNull);
    expect(out(hidden: true), isNull);
  });
}
