// SPDX-License-Identifier: GPL-3.0-or-later
// share kryfo offline from a computer without windows, networkmanager or
// an engine: the computer's side answers from memory
import 'dart:async';

import 'package:kryfo/share_offline/desk/desk_api.dart';
import 'package:kryfo/share_offline/share_api.dart';

// the hashes and words of the mockup (examples, not real files)
const kWinHex =
    '3d0b65bbcf47a1e9c02d85f36b4e1a07c9d2f58b3e6a0c41d97f2b8e5306a9d1';
const kLinHex =
    '31fa53c845c7a1e9c02d85f36b4e1a07c9d2f58b3e6a0c41d97f2b8e5306a9d1';
const kWinWords = ['dial', 'forest', 'humble', 'ozone'];
const kLinWords = ['cradle', 'spoon', 'velvet', 'merit'];

DeskFile winFile() => const DeskFile(
  kind: DeskKind.windows,
  path:
      r'C:\Users\ali\AppData\Local\Programs\Kryfo\share\kryfo-0.6.4-windows-x64-setup.exe',
  size: 39200000,
  digest: kWinHex,
  words: kWinWords,
);

DeskFile linFile() => const DeskFile(
  kind: DeskKind.linux,
  path: '/home/ali/.local/opt/kryfo/share/kryfo-0.6.4-linux-x64.tar.gz',
  size: 46100000,
  digest: kLinHex,
  words: kLinWords,
);

DeskFile apkFile(DeskKind k) => DeskFile(
  kind: k,
  path:
      '/home/ali/.local/share/kryfo/share-pkgs/0.6.4/Kryfo-0.6.4-${k.name}.apk',
  size: k == DeskKind.arm64 ? 92400000 : 172700000,
  digest: kReleaseCert,
  words: kReleaseWords,
);

class FakeDeskShare implements DeskSharePlatform {
  @override
  DeskOs os = DeskOs.windows;
  @override
  String version = '0.6.4';
  DeskFile? own = winFile();
  DeskOwnState ownState = DeskOwnState.ok;
  int ownAsks = 0;
  List<DeskFile> android = [];
  DeskRoute routeIs = const DeskRoute(ip: '192.168.1.24');
  DeskHotspotWay way = DeskHotspotWay.own;
  DeskHotspot? hotspot = const DeskHotspot(
    ssid: 'Share-4821',
    pass: 'tq7m82xkp4',
    ip: '192.168.137.1',
  );
  String? winIp;
  int hotspotStops = 0;
  int settingsOpened = 0;
  String? folder = r'E:\';
  String label = 'USB Drive (E:)';
  Completer<DeskSave>? saving;
  void Function(double)? progress;
  String? note;
  List<DeskFile>? saved;
  FetchStatus fetchNow = const FetchStatus();
  List<DeskKind>? fetched;
  int fetchCancels = 0;

  @override
  Future<DeskOwn> ownInstaller() async {
    ownAsks++;
    final f = own;
    if (f == null) return const DeskOwn.none();
    return DeskOwn(ownState == DeskOwnState.ok ? f : null, ownState);
  }

  @override
  Future<List<DeskFile>> androidFiles() async => android;
  @override
  Future<DeskRoute> route() async => routeIs;
  @override
  Future<DeskHotspotWay> hotspotWay() async => way;
  @override
  Future<DeskHotspot?> startHotspot() async => hotspot;
  @override
  Future<void> stopHotspot() async => hotspotStops++;
  @override
  Future<String?> windowsHotspot() async => winIp;
  @override
  Future<bool> openHotspotSettings() async {
    settingsOpened++;
    return true;
  }

  @override
  Future<String?> pickFolder() async => folder;
  @override
  Future<String> folderLabel(String dir) async => label;

  /// names already in the folder
  List<String> there = [];
  @override
  Future<List<String>> existing(String dir, List<String> names) async => [
    for (final n in names)
      if (there.contains(n)) n,
  ];
  @override
  Future<DeskSave> save(
    String dir,
    List<DeskFile> files,
    String note,
    void Function(double share) progress,
  ) {
    this.note = note;
    saved = files;
    this.progress = progress;
    saving = Completer<DeskSave>();
    return saving!.future;
  }

  @override
  Future<void> openFolder(String dir) async {}
  @override
  Future<bool> fetch(List<DeskKind> kinds) async {
    fetched = kinds;
    fetchNow = FetchStatus(
      running: true,
      files: {for (final k in kinds) k.name: const FetchFile(state: 'waiting')},
    );
    return true;
  }

  @override
  Future<FetchStatus> fetchStatus() async => fetchNow;
  @override
  Future<void> fetchCancel() async => fetchCancels++;
}
