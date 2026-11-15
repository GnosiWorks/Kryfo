// SPDX-License-Identifier: GPL-3.0-or-later
// AppState: the search index fill, and the files library's

part of '../main.dart';

extension AppStateSearch on AppState {
  Future<void> _fillSearch([HaloDb? vault]) async {
    final d = vault ?? live;
    try {
      while (!haloWiping && (vault == null || identical(_openVault, vault))) {
        final p = await d.fillSearchIndex();
        if (vault == null) {
          _liveFill = p;
        } else if (identical(_openVault, vault)) {
          _vaultFill = p;
        }
        _showFill();
        if (p.at >= p.to) break;
        await Future.delayed(const Duration(milliseconds: 60));
      }
    } catch (e) {
      if (vault == null || identical(_openVault, vault)) {
        dlog('search fill stopped: $e');
      }
    }
  }

  // the files library's index (files_index.dart): an older history a batch
  // of ids at a time, then the sizes of what has bytes here. a vault's stops
  // when it shuts
  Future<void> _fillFiles([HaloDb? vault]) async {
    final d = vault ?? live;
    bool on() => !haloWiping && (vault == null || identical(_openVault, vault));
    try {
      while (on()) {
        final p = await d.fillFileIndex();
        if (p.at >= p.to) break;
        await Future.delayed(kFilesFillRest);
      }
      int? next = 0;
      while (on() && next != null) {
        next = await d.sizeFileIndex(after: next);
        await Future.delayed(kFilesFillRest);
      }
    } catch (e) {
      if (on()) dlog('files index: fill stopped (${e.runtimeType})');
    }
  }

  // the search screen's line: the vault's part only while it is open
  void _showFill() {
    final v = _openVault == null ? (at: 0, to: 0) : _vaultFill;
    searchFill.value = (at: _liveFill.at + v.at, to: _liveFill.to + v.to);
  }
}

/// the rest between two batches of the files index's fill
const kFilesFillRest = Duration(milliseconds: 80);
