// SPDX-License-Identifier: GPL-3.0-or-later
// share kryfo offline without a phone or an engine: the platform and the
// server answer from memory, and remember what they were asked
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:kryfo/share_offline/share_api.dart';
import 'package:kryfo/share_offline/share_page.dart';
import 'package:kryfo/share_offline/share_session.dart';

const kFakeWords = ['market', 'gesture', 'unveil', 'pistol'];
const kOtherCert =
    '9d2b4b2c1f0e6a5d8c7b3a2918f7e6d5c4b3a29181716151413121110f0e0d0c';

OwnPackage ownApk({
  String cert = kReleaseCert,
  String? fileCert,
  List<String> abis = const ['arm64-v8a'],
  bool splits = false,
  String package = kOwnPackage,
  int size = 92300000,
}) => OwnPackage(
  package: package,
  path: '/data/app/app.kryfo-1/base.apk',
  size: size,
  version: '0.6.3',
  cert: cert,
  fileCert: fileCert ?? cert,
  filePackage: package,
  fileVersion: '0.6.3',
  splits: splits,
  abis: abis,
);

class FakeSharePlatform implements SharePlatform {
  OwnPackage? own = ownApk();
  bool canWifi = true;
  bool nearby = true;
  Hotspot? hotspot = const Hotspot(
    ssid: 'AndroidShare_4821',
    pass: 'q7xk2mzp9w',
    ip: '192.168.49.1',
  );
  HotspotError? hotspotError;
  String? ownIp;
  int hotspotStops = 0;
  final screenOn = <bool>[];
  final shared = <(String, String)>[];
  (String, String?)? folder = ('content://tree/1234', 'SanDisk');
  Completer<SaveOutcome>? saving;
  void Function(int)? progress;
  String? note;
  int uninstalls = 0;
  int settingsOpened = 0;
  VoidCallback? stoppedCb;
  VoidCallback? backCb;

  @override
  Future<OwnPackage?> ownPackage() async => own;
  @override
  Future<bool> canMakeWifi() async => canWifi;
  @override
  Future<bool> askNearby() async => nearby;
  @override
  Future<(Hotspot?, HotspotError?)> startHotspot() async => hotspot == null
      ? (null, hotspotError ?? HotspotError.refused)
      : (hotspot, null);
  @override
  Future<void> stopHotspot() async => hotspotStops++;
  @override
  Future<String?> userHotspot() async => ownIp;
  @override
  Future<bool> openHotspotSettings() async {
    settingsOpened++;
    return true;
  }

  @override
  Future<void> keepScreenOn(bool on) async => screenOn.add(on);
  @override
  Future<bool> shareApk(String path, String name) async {
    shared.add((path, name));
    return true;
  }

  @override
  Future<(String, String?)?> pickFolder() async => folder;
  @override
  Future<SaveOutcome> saveToFolder({
    required String uri,
    required String name,
    required String note,
    required void Function(int percent) progress,
    String? path,
  }) {
    saved.add((path, name));
    this.note = note;
    this.progress = progress;
    saving = Completer<SaveOutcome>();
    return saving!.future;
  }

  // what each save copied: its path (null: the own file) and name
  final saved = <(String?, String)>[];

  @override
  Future<void> cancelSave() async =>
      saving?.complete(const SaveOutcome(cancelled: true));
  @override
  Future<bool> uninstallSelf() async {
    uninstalls++;
    return true;
  }

  @override
  set onHotspotStopped(VoidCallback? f) => stoppedCb = f;
  @override
  set onSettingsBack(VoidCallback? f) => backCb = f;
}

class FakeShareServer implements ShareServer {
  ShareStatus now = const ShareStatus();
  bool refuse = false;
  int starts = 0;
  final stops = <(Duration, bool)>[];
  Map<String, String>? pages;
  List<ShareFile>? files;
  String? ip;

  @override
  Future<ShareLink?> start({
    required String ip,
    required List<ShareFile> files,
    required Map<String, String> pages,
    required String csp,
  }) async {
    if (refuse) return null;
    starts++;
    this.ip = ip;
    this.files = files;
    this.pages = pages;
    now = const ShareStatus();
    // a fresh token each start, as the engine does
    return ShareLink(
      ip: ip,
      port: 41873,
      short: starts == 1 ? 'k7hq2m' : 'p3wn8d',
      long: 'k7hq2mz4tbcx9vr2wq6ns8afgy',
    );
  }

  @override
  Future<ShareStatus> status() async => now;
  @override
  Future<void> stop({Duration grace = Duration.zero, bool drop = false}) async {
    stops.add((grace, drop));
    now = ShareStatus(served: now.served, stopped: 'asked', down: true);
  }

  @override
  List<String> words(String hex) => hex == kReleaseCert
      ? kReleaseWords
      : hex.length == 64
      ? kFakeWords
      : const [];
}

SharePack testPack({PageFile? older}) => SharePack(
  own: ownApk(),
  version: '0.6.3',
  cert: kReleaseCert,
  words: kReleaseWords,
  files: const [
    ShareFile(
      id: 'arm64',
      path: '/data/app/x/base.apk',
      name: 'Kryfo-0.6.3.apk',
    ),
  ],
  main: const PageFile('arm64', 92300000),
  older: older,
  missing: older == null ? PackageKind.arm32 : null,
  missingSize: older == null ? 86300000 : 0,
);
