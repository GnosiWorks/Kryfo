// SPDX-License-Identifier: GPL-3.0-or-later
// the engine bindings: ffi calls into libhalo, some run on an isolate

part of '../main.dart';

typedef IntArgFn = Void Function(Int32);
typedef IntArgFnDart = void Function(int);
typedef CStrFn = Pointer<Utf8> Function();
typedef CStrFnDart = Pointer<Utf8> Function();
typedef OneArgFn = Pointer<Utf8> Function(Pointer<Utf8>);
typedef OneArgFnDart = Pointer<Utf8> Function(Pointer<Utf8>);
typedef TwoArgFn = Pointer<Utf8> Function(Pointer<Utf8>, Pointer<Utf8>);
typedef TwoArgFnDart = Pointer<Utf8> Function(Pointer<Utf8>, Pointer<Utf8>);
typedef ThreeArgFn =
    Pointer<Utf8> Function(Pointer<Utf8>, Pointer<Utf8>, Pointer<Utf8>);
typedef ThreeArgFnDart =
    Pointer<Utf8> Function(Pointer<Utf8>, Pointer<Utf8>, Pointer<Utf8>);
typedef FourArgFn =
    Pointer<Utf8> Function(
      Pointer<Utf8>,
      Pointer<Utf8>,
      Pointer<Utf8>,
      Pointer<Utf8>,
    );
typedef FourArgFnDart =
    Pointer<Utf8> Function(
      Pointer<Utf8>,
      Pointer<Utf8>,
      Pointer<Utf8>,
      Pointer<Utf8>,
    );
// the calls that seal, open, listen or derive an address: the identity
// they run on comes first (identities.dart)
typedef IdentFn = Pointer<Utf8> Function(Int32);
typedef IdentFnDart = Pointer<Utf8> Function(int);
typedef IdentOneFn = Pointer<Utf8> Function(Int32, Pointer<Utf8>);
typedef IdentOneFnDart = Pointer<Utf8> Function(int, Pointer<Utf8>);
typedef IdentTwoFn =
    Pointer<Utf8> Function(Int32, Pointer<Utf8>, Pointer<Utf8>);
typedef IdentTwoFnDart =
    Pointer<Utf8> Function(int, Pointer<Utf8>, Pointer<Utf8>);
typedef IdentThreeFn =
    Pointer<Utf8> Function(Int32, Pointer<Utf8>, Pointer<Utf8>, Pointer<Utf8>);
typedef IdentThreeFnDart =
    Pointer<Utf8> Function(int, Pointer<Utf8>, Pointer<Utf8>, Pointer<Utf8>);
typedef IdentCounterFn = Pointer<Utf8> Function(Int32, Int32);
typedef IdentCounterFnDart = Pointer<Utf8> Function(int, int);
typedef CounterFn = Pointer<Utf8> Function(Int32);
typedef CounterFnDart = Pointer<Utf8> Function(int);
typedef StrCounterFn = Pointer<Utf8> Function(Pointer<Utf8>, Int32);
typedef StrCounterFnDart = Pointer<Utf8> Function(Pointer<Utf8>, int);

class HaloEngine {
  late final DynamicLibrary _lib;
  late final CStrFnDart _version;
  late final CStrFnDart _genIdentity;
  late final TwoArgFnDart _restoreIdentity;
  late final CStrFnDart _myId;
  late final CStrFnDart _myEdPub;
  late final CStrFnDart _myXPub;
  late final CStrFnDart _myEdPriv;
  late final CStrFnDart _myXPriv;
  late final IdentTwoFnDart _encryptFor;
  late final IdentTwoFnDart _decryptFrom;
  late final Pointer<Utf8> Function(Pointer<Utf8>) _start;
  late final CStrFnDart _drainInbox;
  late final IntArgFnDart _setDebug;
  late final CStrFnDart _getStatus;
  late final CStrFnDart _nostrKick;
  late final CStrFnDart _memStats;
  late final OneArgFnDart _nostrInit;
  late final IdentOneFnDart _nostrSubscribe;
  late final CStrFnDart _nostrPoll;
  late final IdentCounterFnDart _fcPk;
  late final CStrFnDart _txState;
  late final CStrFnDart _relayRows;
  late final int Function() _torPaused;
  late final CStrFnDart _restartTor;
  late final OneArgFnDart _setMode;
  late final OneArgFnDart _idFromEdPub;
  late final TwoArgFnDart _decryptBackup;

  HaloEngine() {
    _lib = haloLibrary();
    _version = _lib.lookupFunction<CStrFn, CStrFnDart>('HaloVersion');
    _genIdentity = _lib.lookupFunction<CStrFn, CStrFnDart>(
      'HaloGenerateIdentity',
    );
    _restoreIdentity = _lib.lookupFunction<TwoArgFn, TwoArgFnDart>(
      'HaloRestoreIdentity',
    );
    _myId = _lib.lookupFunction<CStrFn, CStrFnDart>('HaloMyId');
    _myEdPub = _lib.lookupFunction<CStrFn, CStrFnDart>('HaloMyEdPubkey');
    _myXPub = _lib.lookupFunction<CStrFn, CStrFnDart>('HaloMyXPubkey');
    _myEdPriv = _lib.lookupFunction<CStrFn, CStrFnDart>('HaloMyEdPrivkey');
    _myXPriv = _lib.lookupFunction<CStrFn, CStrFnDart>('HaloMyXPrivkey');
    _encryptFor = _lib.lookupFunction<IdentTwoFn, IdentTwoFnDart>(
      'HaloEncryptFor',
    );
    _decryptFrom = _lib.lookupFunction<IdentTwoFn, IdentTwoFnDart>(
      'HaloDecryptFrom',
    );
    _start = _lib
        .lookupFunction<
          Pointer<Utf8> Function(Pointer<Utf8>),
          Pointer<Utf8> Function(Pointer<Utf8>)
        >('HaloStartListener');
    _drainInbox = _lib.lookupFunction<CStrFn, CStrFnDart>('HaloDrainInbox');
    _getStatus = _lib.lookupFunction<CStrFn, CStrFnDart>('HaloGetStatus');
    _nostrKick = _lib.lookupFunction<CStrFn, CStrFnDart>('HaloNostrKick');
    _memStats = _lib.lookupFunction<CStrFn, CStrFnDart>('HaloMemStats');
    _nostrInit = _lib.lookupFunction<OneArgFn, OneArgFnDart>('HaloNostrInit');
    _nostrSubscribe = _lib.lookupFunction<IdentOneFn, IdentOneFnDart>(
      'HaloNostrSubscribe',
    );
    _nostrPoll = _lib.lookupFunction<CStrFn, CStrFnDart>('HaloNostrPoll');
    _fcPk = _lib.lookupFunction<IdentCounterFn, IdentCounterFnDart>(
      'HaloFirstContactPk',
    );
    _txState = _lib.lookupFunction<CStrFn, CStrFnDart>('HaloTransportState');
    _relayRows = _lib.lookupFunction<CStrFn, CStrFnDart>('HaloRelayRows');
    _torPaused = _lib.lookupFunction<Int32 Function(), int Function()>(
      'HaloTorPaused',
    );
    _restartTor = _lib.lookupFunction<CStrFn, CStrFnDart>('HaloRestartTor');
    _setMode = _lib.lookupFunction<OneArgFn, OneArgFnDart>(
      'HaloSetTransportMode',
    );
    _idFromEdPub = _lib.lookupFunction<OneArgFn, OneArgFnDart>(
      'HaloIdFromEdPub',
    );
    _decryptBackup = _lib.lookupFunction<TwoArgFn, TwoArgFnDart>(
      'HaloDecryptBackup',
    );
    _setDebug = _lib.lookupFunction<IntArgFn, IntArgFnDart>('HaloSetDebug');
    // engine logs to logcat only in debug. release builds stay silent so no
    // onion address, peer id, or tor timing ever lands in the log. a
    // computer started with KRYFO_TRACE=1 writes it to its 0600 file
    _setDebug(desk_trace.engineLogWanted(debug: kDebugMode) ? 1 : 0);
  }

  // every string back from the engine is copied and freed through
  // engineTake (engine_strings.dart), the ones that can hold a key or
  // plaintext through engineTakeSecret
  String version() => engineTake(_version());
  String generateIdentity() => engineTake(_genIdentity());
  String myId() => engineTake(_myId());
  String myEdPubkey() => engineTake(_myEdPub());
  String myXPubkey() => engineTake(_myXPub());
  String myEdPrivkey() => engineTakeSecret(_myEdPriv());
  String myXPrivkey() => engineTakeSecret(_myXPriv());
  // a go panic or fatal error written into [path] (KRYFO_TRACE=1). an
  // engine from before it has no such call: false
  bool traceCrash(String path) {
    final OneArgFnDart f;
    try {
      f = _lib.lookupFunction<OneArgFn, OneArgFnDart>('HaloTraceCrash');
    } catch (_) {
      return false;
    }
    final ptr = path.toNativeUtf8();
    try {
      return engineTake(f(ptr)) == 'ok';
    } finally {
      malloc.free(ptr);
    }
  }

  String startListener(String dataDir) {
    final ptr = dataDir.toNativeUtf8();
    try {
      return engineTake(_start(ptr));
    } finally {
      malloc.free(ptr);
    }
  }

  List<String> drainInbox() {
    final raw = engineTake(_drainInbox());
    if (raw.isEmpty) return const [];
    return raw.split('\n');
  }

  // polled every second by the watchdog
  String getStatus() => _take(_getStatus());

  // every relay socket dropped and reopened now, since window and all
  String nostrKick() => engineTake(_nostrKick());

  // the open chat's peer key, '' for none: its address asks first after a
  // start, the app to the front or a network change, with no turn. looked
  // up on first use so older engines load
  late final OneArgFnDart _nostrFirst = _lib
      .lookupFunction<OneArgFn, OneArgFnDart>('HaloNostrFirst');
  void nostrFirst(String peerXPubHex) {
    final p = peerXPubHex.toNativeUtf8();
    try {
      engineTake(_nostrFirst(p));
    } catch (_) {
      // an older engine without the call
    } finally {
      malloc.free(p);
    }
  }

  // the window came to the front or left it: only that and a network change
  // give the open chat's address its no-turn ask, never a check-in or a
  // push. looked up on first use so older engines load
  late final CounterFnDart _appFront = _lib
      .lookupFunction<CounterFn, CounterFnDart>('HaloAppFront');
  void appFront(bool front) {
    try {
      _take(_appFront(front ? 1 : 0));
    } catch (_) {
      // an older engine without the call
    }
  }

  // the open chat's onion, '' for none: its door dials go first and its
  // onion stops resting. looked up on first use so older engines load
  late final OneArgFnDart _doorFocus = _lib
      .lookupFunction<OneArgFn, OneArgFnDart>('HaloDoorFocus');
  void doorFocus(String onion) {
    final p = onion.toNativeUtf8();
    try {
      engineTake(_doorFocus(p));
    } catch (_) {
      // an older engine without the call
    } finally {
      malloc.free(p);
    }
  }

  // a frame came from them: their onion stops resting
  late final OneArgFnDart _doorAwake = _lib
      .lookupFunction<OneArgFn, OneArgFnDart>('HaloDoorAwake');
  void doorAwake(String onion) {
    final p = onion.toNativeUtf8();
    try {
      engineTake(_doorAwake(p));
    } catch (_) {
      // an older engine without the call
    } finally {
      malloc.free(p);
    }
  }

  // the start's steps since the last call, for a computer's trace: times
  // and counts only. looked up on first use so older engines still load
  late final CStrFnDart _startSteps = _lib.lookupFunction<CStrFn, CStrFnDart>(
    'HaloStartSteps',
  );
  List<String> startSteps() {
    try {
      final raw = engineTake(_startSteps());
      return raw.isEmpty ? const [] : raw.split('\n');
    } catch (_) {
      return const [];
    }
  }

  // the start's new messages are in: the batch of the chats on top of the
  // list caught up. true for an older engine without the call
  late final CStrFnDart _startCaught = _lib.lookupFunction<CStrFn, CStrFnDart>(
    'HaloStartCaught',
  );
  bool startCaught() {
    try {
      return engineTake(_startCaught()) != '0';
    } catch (_) {
      return true;
    }
  }

  // a card is on screen to scan or to show: the hello lane's circuits are
  // built ahead, so the first hello and its answer do not wait for them
  late final CStrFnDart _warmHello = _lib.lookupFunction<CStrFn, CStrFnDart>(
    'HaloNostrWarmHello',
  );
  void nostrWarmHello() {
    try {
      engineTake(_warmHello());
    } catch (_) {
      // an older engine without the call
    }
  }

  // looked up on first use so older engines still load
  late final CStrFnDart _catchupState = _lib.lookupFunction<CStrFn, CStrFnDart>(
    'HaloCatchupState',
  );

  /// (connections still fetching what they missed, connections begun so far)
  (int, int) catchupState() {
    try {
      final p = engineTake(_catchupState()).split(' ');
      return (int.parse(p[0]), int.parse(p[1]));
    } catch (_) {
      return (0, 0);
    }
  }

  // where the last tor reconnect got to. looked up on first use so older
  // engines still load.
  late final CStrFnDart _lastReconnect = _lib
      .lookupFunction<CStrFn, CStrFnDart>('HaloLastReconnect');

  // the transport screen reads it on every refresh
  String lastReconnect() {
    try {
      return engineTake(_lastReconnect());
    } catch (_) {
      // an older engine without the call: nothing to show
      return '';
    }
  }

  // what the go side holds, json
  Map<String, dynamic> memStats() {
    try {
      return jsonDecode(engineTake(_memStats())) as Map<String, dynamic>;
    } catch (_) {
      return const {};
    }
  }

  String nostrInit(String relaysCSV) {
    final ptr = relaysCSV.toNativeUtf8();
    try {
      return engineTake(_nostrInit(ptr));
    } finally {
      malloc.free(ptr);
    }
  }

  String idFromEdPub(String hexPub) {
    final ptr = hexPub.toNativeUtf8();
    try {
      return engineTake(_idFromEdPub(ptr));
    } finally {
      calloc.free(ptr);
    }
  }

  String decryptBackup(String blob, String passphrase) {
    final p1 = blob.toNativeUtf8();
    final p2 = passphrase.toNativeUtf8();
    try {
      return engineTakeSecret(_decryptBackup(p1, p2));
    } finally {
      calloc.free(p1);
      freeSecret(p2);
    }
  }

  // offloaded to a background isolate so a slow relay never freezes the ui.
  // the 1:1 doors ask the dev gate first: a pinned key's lane is the dev
  // chat's alone
  Future<String> nostrSend(int ident, String peerXPubHex, String b64Cipher) =>
      devGate.nostrSend(
        peerXPubHex,
        b64Cipher,
        // a frame no signal seal covers is filled out here, inside the
        // relay's encryption
        out: () => _onPair(
          ident,
          peerXPubHex,
          (pair) =>
              _sendOnIsolate((
                nostr: true,
                ident: ident,
                a: pair,
                b: padRumor(b64Cipher),
                // a hidden chat's: on its own lane, over tor on every route
                hidden: hiddenSendPeer(peerXPubHex),
                rest: false,
              )).timeout(
                const Duration(seconds: 60),
                onTimeout: () => 'error: relay timeout',
              ),
        ),
        room: (priv) => roomSend(priv, peerXPubHex, b64Cipher),
      );

  // [fresh]: someone just added or accepted, heard without a turn
  void nostrSubscribeBg(int ident, String peerXPubHex, {bool fresh = false}) {
    _background(
      devGate.listen(
        peerXPubHex,
        out: () => _onPair(
          ident,
          peerXPubHex,
          (pair) => _subscribeOnIsolate(ident, pair, fresh: fresh),
        ),
        room: (priv) async {
          roomSubscribeBg(priv, peerXPubHex);
          return 'ok';
        },
      ),
      'relay listen',
    );
  }

  // a hidden chat: its address keeps a relay socket of its own
  void nostrSubscribeHiddenBg(
    int ident,
    String peerXPubHex, {
    bool fresh = false,
  }) {
    _background(
      devGate.listen(
        peerXPubHex,
        out: () => _onPair(
          ident,
          peerXPubHex,
          (pair) =>
              _subscribeOnIsolate(ident, pair, fresh: fresh, hidden: true),
        ),
        room: (priv) async {
          roomSubscribeBg(priv, peerXPubHex);
          return 'ok';
        },
      ),
      'relay listen',
    );
  }

  // how tor connects: auto, direct, snowflake, webtunnel, moat or own,
  // with its options as json. "ok" or "error: <code>". the engine applies
  // it itself. looked up on first use so an older engine still loads
  late final TwoArgFnDart _setBridgeMode = _lib
      .lookupFunction<TwoArgFn, TwoArgFnDart>('HaloSetBridgeMode');
  String setBridgeMode(String mode, String opts) {
    try {
      final a = mode.toNativeUtf8();
      final b = opts.toNativeUtf8();
      try {
        return engineTake(_setBridgeMode(a, b));
      } finally {
        malloc.free(a);
        malloc.free(b);
      }
    } on ArgumentError {
      return 'error: no engine';
    }
  }

  // the kept mode, handed over once at start before tor runs. taken with a
  // decoy open too, where a pick is refused
  late final TwoArgFnDart _restoreBridgeMode = _lib
      .lookupFunction<TwoArgFn, TwoArgFnDart>('HaloRestoreBridgeMode');
  String restoreBridgeMode(String mode, String opts) {
    try {
      final a = mode.toNativeUtf8();
      final b = opts.toNativeUtf8();
      try {
        return engineTake(_restoreBridgeMode(a, b));
      } finally {
        malloc.free(a);
        malloc.free(b);
      }
    } on ArgumentError {
      return 'error: no engine';
    }
  }

  // the status line's facts as json, never a line or an address
  late final CStrFnDart _bridgeStatus = _lib.lookupFunction<CStrFn, CStrFnDart>(
    'HaloBridgeStatus',
  );
  String bridgeStatus() {
    try {
      return engineTake(_bridgeStatus());
    } on ArgumentError {
      return '{}';
    }
  }

  // the route the engine is on now
  late final CStrFnDart _transportMode = _lib
      .lookupFunction<CStrFn, CStrFnDart>('HaloTransportMode');
  String transportMode() {
    try {
      return engineTake(_transportMode());
    } on ArgumentError {
      return '';
    }
  }

  // automatic tries again now, after it gave up
  late final CStrFnDart _bridgeRetry = _lib.lookupFunction<CStrFn, CStrFnDart>(
    'HaloBridgeRetry',
  );
  void bridgeRetry() {
    try {
      _take(_bridgeRetry());
    } on ArgumentError {
      // an older engine: tor keeps its own schedule
    }
  }

  // off the private route something needs tor (the files service): on
  // automatic tor stays off the network there until this is said
  late final CStrFnDart _wantTor = _lib.lookupFunction<CStrFn, CStrFnDart>(
    'HaloWantTor',
  );
  void wantTor() {
    try {
      _take(_wantTor());
    } on ArgumentError {
      // an older engine
    }
  }

  // a check per line of the last lines handed over, as json
  late final CStrFnDart _lineChecks = _lib.lookupFunction<CStrFn, CStrFnDart>(
    'HaloBridgeLineChecks',
  );
  String bridgeLineChecks() {
    try {
      return engineTake(_lineChecks());
    } on ArgumentError {
      return '[]';
    }
  }

  // what automatic remembers, and the built-in and tor project lines the
  // engine refreshed: json for the store, an error while a decoy is open
  String autoMemory() => _keep('HaloAutoMemory');
  String bridgeCache() => _keep('HaloBridgeCache');
  String setAutoMemory(String json) => _give('HaloSetAutoMemory', json);
  String setBridgeCache(String json) => _give('HaloSetBridgeCache', json);

  String _keep(String symbol) {
    try {
      return engineTake(_lib.lookupFunction<CStrFn, CStrFnDart>(symbol)());
    } on ArgumentError {
      return '{"error":"no engine"}';
    }
  }

  String _give(String symbol, String json) {
    try {
      final a = json.toNativeUtf8();
      try {
        return _take(_lib.lookupFunction<OneArgFn, OneArgFnDart>(symbol)(a));
      } finally {
        malloc.free(a);
      }
    } on ArgumentError {
      return 'error: no engine';
    }
  }

  // google push: the fcm token sealed once to the gateway's key, a new seal
  // each call (engine/push_seal.go). "error: ..." for a key or a token that
  // is not one, or an engine without the call
  String pushSeal(String publicKey, String token) {
    final k = publicKey.toNativeUtf8();
    final t = token.toNativeUtf8();
    try {
      return engineTake(
        _lib.lookupFunction<TwoArgFn, TwoArgFnDart>('HaloPushSeal')(k, t),
      );
    } catch (_) {
      return 'error: no engine';
    } finally {
      malloc.free(k);
      malloc.free(t);
    }
  }

  // the bridges that come with kryfo for one transport
  List<String> builtinBridges(String transport) {
    try {
      final a = transport.toNativeUtf8();
      try {
        final r =
            jsonDecode(
                  engineTake(
                    _lib.lookupFunction<OneArgFn, OneArgFnDart>(
                      'HaloBuiltinBridges',
                    )(a),
                  ),
                )
                as Map<String, dynamic>;
        return [for (final l in (r['lines'] as List? ?? const [])) '$l'];
      } finally {
        malloc.free(a);
      }
    } catch (_) {
      return const [];
    }
  }

  void restartTor() => _take(_restartTor());

  // tor reconnected now, past the floor and any reconnect still running.
  // 'ok' or why not. off the ui thread: it waits on tor's control port
  Future<String> reconnectNow() => _torCtlOnIsolate('HaloReconnectNow');

  // the same for a send that waited long, made by the strip itself: refused
  // while a bounce under a minute old still brings the route back
  Future<String> reconnectForWait() => _torCtlOnIsolate('HaloReconnectWaiting');

  // android reports a new default network: tor is bounced once it has been
  // quiet a few seconds. looked up on first use so older engines still load.
  late final CounterFnDart _networkState = _lib
      .lookupFunction<CounterFn, CounterFnDart>('HaloNetworkState');
  // [online]: whether there is a network after the change. with none the
  // engine resets its floors and waits for one before it bounces
  void networkChanged({bool online = true}) {
    try {
      _take(_networkState(online ? 1 : 0));
    } catch (_) {
      // an older engine without the call: tor keeps its own schedule
    }
  }

  // what connectivity sees, on every event: with the watch's word the
  // engine tells a dispute from an outage. looked up on first use
  late final CounterFnDart _connectivitySeen = _lib
      .lookupFunction<CounterFn, CounterFnDart>('HaloConnectivitySeen');
  void connectivitySeen(bool on) {
    try {
      _take(_connectivitySeen(on ? 1 : 0));
    } catch (_) {
      // an older engine without the call
    }
  }

  // android's word on the default network as json (validated, captive
  // portal, vpn, type), for automatic bridges. looked up on first use
  late final OneArgFnDart _networkDetail = _lib
      .lookupFunction<OneArgFn, OneArgFnDart>('HaloNetworkDetail');
  void networkDetail(String json) {
    try {
      final a = json.toNativeUtf8();
      try {
        _take(_networkDetail(a));
      } finally {
        malloc.free(a);
      }
    } catch (_) {
      // an older engine without the call
    }
  }

  // a check-in begins or ends: automatic starts no pass inside one
  late final CounterFnDart _checkInWindow = _lib
      .lookupFunction<CounterFn, CounterFnDart>('HaloCheckIn');
  // [ago]: seconds since the job began, so the engine times the check-in's
  // turns from the job
  void checkInWindow(bool on, {int ago = 0}) {
    try {
      _take(_checkInWindow(on ? 1 + ago : 0));
    } catch (_) {
      // an older engine without the call
    }
  }

  static String _take(Pointer<Utf8> p) => engineTake(p);

  // the registry is a request over tor, so it runs off the ui thread
  Future<String> handleCheck(String h) =>
      _ffiOnIsolate('HaloHandleCheck', [h], wait: registryWait);

  // the decoy's read-only lookups, on a lane of their own whose socks name
  // is made again for every decoy session (engine/quiet.go)
  Future<String> decoyHandleCheck(String h) =>
      _ffiOnIsolate('HaloDecoyHandleCheck', [h], wait: registryWait);

  Future<String> decoyTorGetJson(String url) => _ffiOnIsolate(
    'HaloDecoyTorGetJSON',
    [url],
    wait: const Duration(seconds: 80),
    what: 'tor',
  );

  Future<String> decoyTorPost(String url, String body) => _ffiOnIsolate(
    'HaloDecoyTorPost',
    [url, body],
    wait: const Duration(seconds: 80),
    what: 'tor',
  );

  late final CStrFnDart _decoyLaneNew = _lib.lookupFunction<CStrFn, CStrFnDart>(
    'HaloDecoyLaneNew',
  );

  /// a decoy session opens: its lookups go under a new socks name
  void decoyLaneNew() => engineTake(_decoyLaneNew());

  Future<String> handleClaim(String h, String invite, String bio) =>
      _ffiOnIsolate('HaloHandleClaim', [h, invite, bio], wait: registryWait);

  /// takes back a handle this key let go in the last 30 days
  Future<String> handleReclaim(String h, String invite, String bio) =>
      _ffiOnIsolate('HaloHandleReclaim', [h, invite, bio], wait: registryWait);

  Future<String> handleRelease(String h) =>
      _ffiOnIsolate('HaloHandleRelease', [h], wait: registryWait);

  Future<String> handleListing(String h, bool listed, String name) =>
      _ffiOnIsolate('HaloHandleListing', [
        h,
        listed ? '1' : '0',
        name,
      ], wait: registryWait);

  // the helper app mode (engine/knock.go). an engine without the calls
  // answers with an error and the mode stays hidden
  Future<String> _knock(String symbol, List<String> args, Duration wait) =>
      _ffiOnIsolate(
        symbol,
        args,
        wait: wait,
        what: 'knock',
      ).catchError((Object e) => 'error: ${e.runtimeType}');

  Future<String> knockAddresses(String excludeJson) =>
      _knock('HaloKnockAddresses', [excludeJson], const Duration(seconds: 10));

  Future<String> knockRegister(String itemsJson) =>
      _knock('HaloKnockRegister', [itemsJson], const Duration(seconds: 100));

  Future<String> knockCheck() =>
      _knock('HaloKnockCheck', const [], const Duration(seconds: 100));

  // tell the engine whether to route through tor. it decides the route; the
  // relay list for each mode is chosen below.
  String setTransportMode(String mode) {
    final p = mode.toNativeUtf8();
    try {
      return engineTake(_setMode(p));
    } finally {
      malloc.free(p);
    }
  }

  // what the tor project advises for a country, and the country it
  // guesses from the address it sees. outside tor, through meek, and only
  // with the person's yes. off the ui isolate: a network round trip
  Future<String> moatSettings(String country) => _ffiOnIsolate(
    'HaloMoatSettings',
    [
      jsonEncode({
        'consent': true,
        'via': 'meek',
        if (country.isNotEmpty) 'country': country,
      }),
    ],
    wait: const Duration(seconds: 60),
    what: 'moat',
  );

  // everything the transport knows, in one read. no inference on this side.
  Map<String, dynamic> transportState() {
    try {
      return jsonDecode(engineTake(_txState())) as Map<String, dynamic>;
    } catch (_) {
      return const {};
    }
  }

  // the relay rows alone, as in transportState()['relays'] without the
  // catch-ups: the samplers read these every few seconds, and the full
  // state walks every address
  List? relayRows() {
    try {
      return jsonDecode(engineTake(_relayRows())) as List?;
    } catch (_) {
      return null;
    }
  }

  // the main identity's v3 first-contact address at [counter]: no other
  // identity has one (fcKeyPk)
  String firstContactPk(int ident, int counter) =>
      engineTake(_fcPk(ident, counter));

  // the public half of an invite's random first-contact key, an error
  // string for 32 bytes that are not a secp256k1 key
  late final OneArgFnDart _fcKeyPk = _lib
      .lookupFunction<OneArgFn, OneArgFnDart>('HaloFcKeyPk');
  String fcKeyPk(String skHex) {
    final p = skHex.toNativeUtf8();
    try {
      return engineTake(_fcKeyPk(p));
    } finally {
      freeSecret(p);
    }
  }

  // listen on, or let go of, invite [inviteId]'s first-contact key of
  // [ident]
  Future<String> subscribeFcKey(int ident, String inviteId, String skHex) =>
      _identFfiOnIsolate('HaloNostrSubscribeFcKey', ident, [inviteId, skHex]);
  Future<String> unsubscribeFcKey(int ident, String inviteId) =>
      _identFfiOnIsolate('HaloNostrUnsubscribeFcKey', ident, [inviteId]);

  // identity v4 invites (invite_v4.go): the face signature over a face
  // text by the legacy ed key, an onion key's address, the seal key a v4
  // first contact to my [ident] from [senderXHex] must carry
  late final OneArgFnDart _faceSign = _lib
      .lookupFunction<OneArgFn, OneArgFnDart>('HaloFaceSign');
  String faceSign(String msgHex) {
    final p = msgHex.toNativeUtf8();
    try {
      return engineTake(_faceSign(p));
    } finally {
      malloc.free(p);
    }
  }

  late final OneArgFnDart _onionOfKey = _lib
      .lookupFunction<OneArgFn, OneArgFnDart>('HaloOnionOfKey');
  String onionOfKey(String keyHex) {
    final p = keyHex.toNativeUtf8();
    try {
      return engineTake(_onionOfKey(p));
    } finally {
      malloc.free(p);
    }
  }

  late final IdentOneFnDart _helloSealPk = _lib
      .lookupFunction<IdentOneFn, IdentOneFnDart>('HaloHelloSealPk');
  String helloSealPk(int ident, String senderXHex) {
    final p = senderXHex.toNativeUtf8();
    try {
      return engineTake(_helloSealPk(ident, p));
    } finally {
      malloc.free(p);
    }
  }

  // a hello or a v4 opener from my [ident] to [fcPk], the first-contact key
  // of an invite answered by [ownerXHex], under the two's hello seal key
  Future<String> sendHello(
    int ident,
    String ownerXHex,
    String fcPk,
    String msg,
  ) =>
      _identFfiOnIsolate(
        // a hidden chat's person: over tor on every route
        hiddenSendPeer(ownerXHex)
            ? 'HaloNostrSendHelloHidden'
            : 'HaloNostrSendHello',
        ident,
        [ownerXHex, fcPk, padRumor(msg)],
      ).timeout(
        const Duration(seconds: 60),
        onTimeout: () => 'error: relay timeout',
      );

  // an identity other than the main one, by its x25519 key, and let go
  late final IdentOneFnDart _identityPut = _lib
      .lookupFunction<IdentOneFn, IdentOneFnDart>('HaloIdentityPut');
  late final IdentFnDart _identityDrop = _lib
      .lookupFunction<IdentFn, IdentFnDart>('HaloIdentityDrop');
  String identityPut(int ident, String xPrivHex) {
    final p = xPrivHex.toNativeUtf8();
    try {
      return engineTake(_identityPut(ident, p));
    } finally {
      freeSecret(p);
    }
  }

  String identityDrop(int ident) => engineTake(_identityDrop(ident));

  // a pair a v4 first contact made: its address seed
  Future<String> pairSeed(int ident, String peerXPubHex, String seedHex) =>
      _identFfiOnIsolate('HaloPairSeed', ident, [peerXPubHex, seedHex]);

  // how far our stores walked the address [arg] names (a device pair's as
  // deviceListenBg takes it) in this process: '1' every store to the bottom
  // with nothing of it waiting for the app, 'p' one store, '0' none, and
  // for an engine without the call
  late final IdentOneFnDart _addrCaught = _lib
      .lookupFunction<IdentOneFn, IdentOneFnDart>('HaloAddrCaught');
  String addrCaught(int ident, String arg) {
    final p = arg.toNativeUtf8();
    try {
      final r = engineTake(_addrCaught(ident, p));
      if (r.startsWith('error')) return r;
      return r == '1' || r == 'p' ? r : '0';
    } catch (e) {
      return 'error: ${e.runtimeType}';
    } finally {
      malloc.free(p);
    }
  }

  // a linked computer not confirmed as linked, or removed: the engine
  // sends nothing, what it would send again on its own included
  late final IdentFnDart _sendHold = _lib.lookupFunction<IdentFn, IdentFnDart>(
    'HaloSendHold',
  );
  void sendHold(bool on) {
    try {
      engineTake(_sendHold(on ? 1 : 0));
    } catch (e) {
      dlog('engine: send hold not set (${e.runtimeType})');
    }
  }

  // light cover traffic may run (cover_traffic.dart)
  late final IdentFnDart _coverSet = _lib.lookupFunction<IdentFn, IdentFnDart>(
    'HaloCoverSet',
  );
  void coverSet(bool on) {
    try {
      engineTake(_coverSet(on ? 1 : 0));
    } catch (e) {
      dlog('engine: cover not set (${e.runtimeType})');
    }
  }

  // the app's own gates, the switch aside: the stores' word is asked then
  late final IdentFnDart _coverGates = _lib
      .lookupFunction<IdentFn, IdentFnDart>('HaloCoverGates');
  void coverGates(bool ok) {
    try {
      engineTake(_coverGates(ok ? 1 : 0));
    } catch (e) {
      dlog('engine: cover gates not set (${e.runtimeType})');
    }
  }

  // the everyday side's blocked peers, a json list of keys: never a target
  late final OneArgFnDart _coverBlocked = _lib
      .lookupFunction<OneArgFn, OneArgFnDart>('HaloCoverBlocked');
  void coverBlocked(String peersJson) {
    final p = peersJson.toNativeUtf8();
    try {
      engineTake(_coverBlocked(p));
    } finally {
      malloc.free(p);
    }
  }

  // a backup was restored: the old install's knock registrations are not
  // known, so no cover for their month
  late final CStrFnDart _coverRestored = _lib
      .lookupFunction<CStrFn, CStrFnDart>('HaloCoverRestored');
  void coverRestored() {
    try {
      engineTake(_coverRestored());
    } catch (e) {
      dlog('engine: cover restore not told (${e.runtimeType})');
    }
  }

  // a knock mode used before 0.6.4 left no stamp: one now, if none is kept
  late final CStrFnDart _coverOldKnocks = _lib
      .lookupFunction<CStrFn, CStrFnDart>('HaloCoverOldKnocks');
  void coverOldKnocks() {
    try {
      engineTake(_coverOldKnocks());
    } catch (e) {
      dlog('engine: cover stamp not told (${e.runtimeType})');
    }
  }

  // what holds cover back for a while, the app's word aside: "" for nothing
  late final CStrFnDart _coverHeld = _lib.lookupFunction<CStrFn, CStrFnDart>(
    'HaloCoverHeld',
  );
  String coverHeld() => engineTake(_coverHeld());

  // linked devices: device-pair args ("x/their/my") on or off in the
  // engine. off refuses every one, as today
  late final IdentFnDart _devicePairsOn = _lib
      .lookupFunction<IdentFn, IdentFnDart>('HaloDevicePairsOn');
  String devicePairsOn(bool on) => engineTake(_devicePairsOn(on ? 1 : 0));

  // listening on a device pair (device_receive.dart): [arg] "x/their/my"
  // for its opener address, "x/their/my.seed" for the seeded pair
  // a contact's device pair is never the dev chat's (devPairRefused)
  // [hidden]: a hidden chat's contact's device pair, on a lane of its own
  void deviceListenBg(int ident, String arg, {bool hidden = false}) {
    if (devPairRefused(ident, arg)) return;
    deviceTagStep(
      ident,
      arg,
      () => _subscribeOnIsolate(ident, arg, hidden: hidden),
    );
  }

  // no more listening on a device pair, by its tag; its files go
  void deviceUnlistenBg(int ident, String arg) => deviceTagStep(
    ident,
    arg,
    () => _identFfiOnIsolate('HaloNostrUnsubscribe', ident, [arg]),
  );

  // a copy to a device pair, [arg] "x/their/my.seed" (device_send.dart):
  // on the seeded pair, or with [opener] to the receiver's opener address.
  // a contact's device pair is never the dev chat's (devPairRefused)
  Future<String> nostrSendDevice(
    int ident,
    String arg,
    String b64Cipher, {
    bool opener = false,
  }) {
    if (devPairRefused(ident, arg)) {
      return Future.value(kDevRefused);
    }
    return _identFfiOnIsolate(
      opener ? 'HaloNostrSendDeviceOpener' : 'HaloNostrSend',
      ident,
      [arg, padRumor(b64Cipher)],
    ).timeout(
      const Duration(seconds: 60),
      onTimeout: () => 'error: relay timeout',
    );
  }

  // a linked computer's sealed last word to its own phone, [arg] as
  // nostrSendDevice's: the one send the engine lets past its hold, the
  // first cipher handed and no other (send_hold.go)
  Future<String> nostrSendLast(
    int ident,
    String arg,
    String b64Cipher, {
    bool opener = false,
  }) {
    if (devPairRefused(ident, arg)) {
      return Future.value(kDevRefused);
    }
    return _identFfiOnIsolate('HaloNostrSendLast', ident, [
      arg,
      padRumor(b64Cipher),
      opener ? 'opener' : '',
    ]).timeout(
      const Duration(seconds: 60),
      onTimeout: () => 'error: relay timeout',
    );
  }

  // a linked computer's sealed ask to its own phone while its start check
  // holds it, [arg] as nostrSendDevice's: a few per process go past the
  // engine's hold (send_hold.go)
  Future<String> nostrSendAsk(
    int ident,
    String arg,
    String b64Cipher, {
    bool opener = false,
  }) {
    if (devPairRefused(ident, arg)) {
      return Future.value(kDevRefused);
    }
    return _identFfiOnIsolate('HaloNostrSendAsk', ident, [
      arg,
      padRumor(b64Cipher),
      opener ? 'opener' : '',
    ]).timeout(
      const Duration(seconds: 60),
      onTimeout: () => 'error: relay timeout',
    );
  }

  // an eight digit pair code (pair_flow.dart): a run in the engine named by
  // its handle. share puts the offer up and gives the code to show; join
  // takes the typed code as bytes, zeroed once the engine read them; step
  // is one round over the relays. the keys never come out
  Future<String> pairShare(Uint8List invite) => _pairOnIsolate(
    'HaloPairShare',
    base64Encode(invite),
  ).timeout(const Duration(seconds: 150), onTimeout: () => pairUnreached);

  late final TwoArgFnDart _pairJoin = _lib
      .lookupFunction<TwoArgFn, TwoArgFnDart>('HaloPairJoin');
  String pairJoin(String code, Uint8List invite) {
    final c = code.toNativeUtf8();
    final i = base64Encode(invite).toNativeUtf8();
    try {
      return engineTake(_pairJoin(c, i));
    } finally {
      freeSecret(c);
      malloc.free(i);
    }
  }

  Future<String> pairStep(int handle) => _pairHandleOnIsolate(
    'HaloPairStep',
    handle,
  ).timeout(const Duration(seconds: 100), onTimeout: () => 'unreached');

  Future<void> pairClose(int handle) =>
      _pairHandleOnIsolate('HaloPairCancel', handle);

  // a decoy's pairing round: box [box]'s addresses read on the decoy's own
  // lane, nothing put up, nothing answered. "look" or "unreached"
  Future<String> decoyPairLook(String box) async {
    final r = await _ffiOnIsolate(
      'HaloDecoyPairLook',
      [box],
      wait: const Duration(seconds: 100),
      what: 'relay',
    );
    return r == 'look' ? 'look' : 'unreached';
  }

  // unlike every other subscription this needs no contacts
  void subscribeFirstContactBg(int ident, int counter) {
    _background(_fcSubscribeOnIsolate(ident, counter), 'first contact listen');
  }

  // the same, waited on: 'ok', or why the address is not listened on
  Future<String> subscribeFirstContact(int ident, int counter) =>
      _fcSubscribeOnIsolate(ident, counter);

  late final int Function() _fcRelays = _lib
      .lookupFunction<Int32 Function(), int Function()>(
        'HaloFirstContactRelays',
      );

  // how many relays the first-contact listener is on, -1 with none
  int firstContactRelays() => _fcRelays();

  // introduce ourselves to someone who has never heard of us.
  Future<String> sendFirstContact(
    int ident,
    String peerXPubHex,
    String fcPk,
    String b64Cipher,
  ) => devGate.sendFirstContact(
    peerXPubHex,
    fcPk,
    b64Cipher,
    out: () => _onPair(
      ident,
      peerXPubHex,
      (pair) =>
          _fcSendOnIsolate(
            ident,
            pair,
            fcPk,
            padRumor(b64Cipher),
            // a hidden chat's person: over tor on every route
            hidden: hiddenSendPeer(peerXPubHex),
          ).timeout(
            const Duration(seconds: 60),
            onTimeout: () => 'error: relay timeout',
          ),
    ),
    room: (priv) => roomSendFirstContact(priv, peerXPubHex, fcPk, b64Cipher),
  );

  // it cannot wait on the dev chat, so it never names a pinned key
  String nostrSubscribe(int ident, String peerXPubHex) {
    if (devGate.names(xPub: peerXPubHex)) return kDevRefused;
    final ptr = peerXPubHex.toNativeUtf8();
    try {
      return engineTake(_nostrSubscribe(ident, ptr));
    } finally {
      malloc.free(ptr);
    }
  }

  // POST json over tor (badge invoices). keeps 2xx bodies, unlike torGet.
  // off the ui thread, since it waits on a rendezvous and a round trip.
  Future<String> torPost(String url, String body) => _ffiOnIsolate(
    'HaloTorPost',
    [url, body],
    wait: const Duration(seconds: 80),
    what: 'tor',
  );

  // GET over tor that accepts any 2xx: the badge service replies 202 while
  // a donation is still unconfirmed. off the ui thread, as above.
  Future<String> torGetJson(String url) => _ffiOnIsolate(
    'HaloTorGetJSON',
    [url],
    wait: const Duration(seconds: 80),
    what: 'tor',
  );

  // someone's @name by url, over tor on every route, on a circuit made for
  // this read alone
  Future<String> freshTorGetJson(String url) => _ffiOnIsolate(
    'HaloFreshTorGetJSON',
    [url],
    wait: const Duration(seconds: 80),
    what: 'tor',
  );

  // people search over tor, on a circuit made for this search alone
  Future<String> searchPost(String url, String body) => _ffiOnIsolate(
    'HaloSearchPost',
    [url, body],
    wait: const Duration(seconds: 80),
    what: 'tor',
  );

  // the own handle's lookup, on the lane its claim and release take, apart
  // from people search and others' handles
  Future<String> ownHandleGetJson(String url) => _ffiOnIsolate(
    'HaloOwnHandleGetJSON',
    [url],
    wait: const Duration(seconds: 80),
    what: 'tor',
  );

  // the gif relay, on a lane of its own: search, trending, and a picture
  // into [path] whole or not at all ("ok <n>"). the route people search
  // takes. a wait that runs out says gif, not tor: off the onion route
  // there is no tor to blame
  Future<String> gifPost(String url, String body) => _ffiOnIsolate(
    'HaloGifPost',
    [url, body],
    wait: const Duration(seconds: 60),
    what: 'gif',
  );

  Future<String> gifGet(String url) => _ffiOnIsolate(
    'HaloGifGet',
    [url],
    wait: const Duration(seconds: 60),
    what: 'gif',
  );

  Future<String> gifGetFile(String url, String path) => _ffiOnIsolate(
    'HaloGifGetFile',
    [url, path],
    wait: const Duration(seconds: 80),
    what: 'gif',
  );

  // the files service (file_drop.dart): a send or a fetch runs on an
  // isolate for as long as the file takes; its progress and its stop are
  // asked for here, by "s:<message id>" or "f:<file id>"
  Future<String> fileSend(String job) => _ffiOnIsolate(
    'HaloFileSend',
    [job],
    wait: const Duration(hours: 2),
    what: 'files',
  );

  Future<String> fileFetch(String job) => _ffiOnIsolate(
    'HaloFileFetch',
    [job],
    wait: const Duration(hours: 2),
    what: 'files',
  );

  Future<String> fileGot(String host, String id, String token) => _ffiOnIsolate(
    'HaloFileGot',
    [host, id, token],
    wait: const Duration(minutes: 3),
    what: 'files',
  );

  Future<String> fileValues(String job) => _ffiOnIsolate(
    'HaloFileValues',
    [job],
    wait: const Duration(minutes: 1),
    what: 'files',
  );

  Future<String> fileTakeBack(String job) => _ffiOnIsolate(
    'HaloFileDrop',
    [job],
    wait: const Duration(minutes: 3),
    what: 'files',
  );

  late final OneArgFnDart _fileProgress = _lib
      .lookupFunction<OneArgFn, OneArgFnDart>('HaloFileProgress');
  late final OneArgFnDart _fileCancel = _lib
      .lookupFunction<OneArgFn, OneArgFnDart>('HaloFileCancel');

  /// (done, total) bytes of a transfer under way, or null
  (int, int)? fileProgress(String key) {
    final p = fileProgressOf(key);
    return p == null ? null : (p.done, p.total);
  }

  /// the same, and whether a send is still doing its work, before any
  /// byte goes
  ({int done, int total, bool preparing})? fileProgressOf(String key) {
    final k = key.toNativeUtf8();
    try {
      return parseFileProgress(engineTake(_fileProgress(k)));
    } finally {
      malloc.free(k);
    }
  }

  void fileCancel(String key) {
    final k = key.toNativeUtf8();
    try {
      engineTake(_fileCancel(k));
    } finally {
      malloc.free(k);
    }
  }

  // what the relays delivered, one entry per event (relay_poll.dart). room
  // frames in it are plaintext, so it is zeroed on the way back
  RelayBatch nostrPoll() => parseRelayPoll(engineTakeSecret(_nostrPoll()));

  late final TwoArgFnDart _nostrAck = _lib
      .lookupFunction<TwoArgFn, TwoArgFnDart>('HaloNostrAck');

  // a batch from nostrPoll kept, but for the places in it at [failed]: the
  // engine remembers the rest as seen and offers those again. those at
  // [held] stay on the relay until a full shelf has room
  String nostrAck(
    String token,
    List<int> failed, {
    List<int> held = const [],
    List<String> groups = const [],
  }) {
    final a = token.toNativeUtf8();
    final b = jsonEncode(
      held.isEmpty ? failed : {'f': failed, 'h': held, 'g': groups},
    ).toNativeUtf8();
    try {
      return engineTake(_nostrAck(a, b));
    } finally {
      malloc.free(a);
      malloc.free(b);
    }
  }

  // the wipe stops every relay listener and takes tor off the network before
  // it deletes, so nothing is written back into the folders it empties
  Future<String> wipeHold() => _torCtlOnIsolate('HaloWipeHold');

  // check-ins put tor to sleep and wake it, off the ui thread
  Future<String> torStop() => _torCtlOnIsolate('HaloTorStop');
  Future<String> torResume() => _torCtlOnIsolate('HaloTorResume');
  // a phone's onion key is handed in from its seal for every start
  Future<String> startListenerBg(String dataDir) => onDesktop
      ? _startListenerOnIsolate(dataDir)
      : startWithSealedOnion(
          dataDir,
          EngineOnionHold(_lib),
          _startListenerOnIsolate,
        );
  // a linked device's tor is a client with no onion of its own, from here
  // to the end of the process (engine/tor_client.go)
  Future<String> torClientOnly() => _torCtlOnIsolate('HaloTorClientOnly');
  // whether the engine holds tor asleep. a wake that failed has let it run
  // already, whatever the app thinks
  bool torPaused() => _torPaused() == 1;

  // the decoy's identity: pure engine calls that touch no engine state and
  // log nothing (engine/quiet.go)
  late final CStrFnDart _quietNew = _lib.lookupFunction<CStrFn, CStrFnDart>(
    'HaloQuietIdentity',
  );
  late final ThreeArgFnDart _quietDescribe = _lib
      .lookupFunction<ThreeArgFn, ThreeArgFnDart>('HaloQuietDescribe');
  late final StrCounterFnDart _quietFc = _lib
      .lookupFunction<StrCounterFn, StrCounterFnDart>(
        'HaloQuietFirstContactPk',
      );

  // {ed_priv, x_priv, onion_key, id, ed_pub, x_pub, onion}, or null
  Map<String, dynamic>? quietIdentity() => _quietJson(_quietNew());

  Map<String, dynamic>? quietDescribe(String ed, String x, String onion) {
    final a = ed.toNativeUtf8(), b = x.toNativeUtf8(), c = onion.toNativeUtf8();
    try {
      return _quietJson(_quietDescribe(a, b, c));
    } finally {
      freeSecret(a);
      freeSecret(b);
      freeSecret(c);
    }
  }

  String quietFirstContactPk(String xPriv, int counter) {
    final a = xPriv.toNativeUtf8();
    try {
      return engineTake(_quietFc(a, counter));
    } finally {
      freeSecret(a);
    }
  }

  // the hidden chats' sealing (engine/vault.go): pure calls that touch no
  // engine state and log nothing. looked up on first use
  late final CStrFnDart _vaultKeys = _lib.lookupFunction<CStrFn, CStrFnDart>(
    'HaloVaultKeys',
  );
  late final TwoArgFnDart _vaultSeal = _lib
      .lookupFunction<TwoArgFn, TwoArgFnDart>('HaloVaultSeal');
  late final TwoArgFnDart _vaultOpenMany = _lib
      .lookupFunction<TwoArgFn, TwoArgFnDart>('HaloVaultOpenMany');

  // a new vault's sealing pair: the public half for the everyday side, the
  // private half kept in the vault
  ({String pub, String priv}) vaultKeys() {
    final out = engineTakeSecret(_vaultKeys());
    // the engine's errors never carry a key
    if (out.isEmpty || out.startsWith('error')) throw StateError(out);
    final j = jsonDecode(out) as Map<String, dynamic>;
    return (pub: j['pub'] as String, priv: j['priv'] as String);
  }

  // the bytes in b64 sealed to pub, as base64, or an error line
  String vaultSeal(String pub, String b64) {
    final a = pub.toNativeUtf8(), b = b64.toNativeUtf8();
    try {
      return _take(_vaultSeal(a, b));
    } finally {
      malloc.free(a);
      malloc.free(b);
    }
  }

  // sealed items opened in one call, in order: base64, or null where one
  // will not open. a call that fails as a whole throws
  List<String?> vaultOpenMany(String priv, List<String> b64s) {
    final a = priv.toNativeUtf8(), b = jsonEncode(b64s).toNativeUtf8();
    try {
      final out = engineTakeSecret(_vaultOpenMany(a, b));
      // the engine's errors never carry a key
      if (out.startsWith('error')) throw StateError(out);
      final list = [for (final s in jsonDecode(out) as List) s as String?];
      if (list.length != b64s.length) throw StateError('vault open: count');
      return list;
    } finally {
      freeSecret(a);
      malloc.free(b);
    }
  }

  Map<String, dynamic>? _quietJson(Pointer<Utf8> p) {
    final s = engineTakeSecret(p);
    if (s.startsWith('error')) return null;
    try {
      return jsonDecode(s) as Map<String, dynamic>;
    } catch (_) {
      return null;
    }
  }

  String restoreIdentity(String edPriv, String xPriv) {
    final c1 = edPriv.toNativeUtf8();
    final c2 = xPriv.toNativeUtf8();
    try {
      return engineTake(_restoreIdentity(c1, c2));
    } finally {
      freeSecret(c1);
      freeSecret(c2);
    }
  }

  String encryptFor(int ident, String peerPub, String plain) {
    final cPub = peerPub.toNativeUtf8();
    final cPlain = plain.toNativeUtf8();
    try {
      return engineTake(_encryptFor(ident, cPub, cPlain));
    } finally {
      calloc.free(cPub);
      calloc.free(cPlain);
    }
  }

  String decryptFrom(int ident, String peerPub, String b64) {
    final cPub = peerPub.toNativeUtf8();
    final cB64 = b64.toNativeUtf8();
    try {
      return engineTakeSecret(_decryptFrom(ident, cPub, cB64));
    } finally {
      calloc.free(cPub);
      calloc.free(cB64);
    }
  }

  // offloaded to a background isolate so a slow tor dial never freezes the ui.
  // [rest]: not a message (a receipt, an edit, a control), so its dial
  // waits behind messages in the engine's queue
  Future<String> sendTo(String addr, String msg, {bool rest = false}) =>
      devGate.sendTo(
        addr,
        out: () =>
            _sendOnIsolate((
              nostr: false,
              ident: kMainIdent,
              a: addr,
              b: msg,
              hidden: false,
              rest: rest,
            )).timeout(
              const Duration(seconds: 15),
              onTimeout: () => 'error: onion timeout',
            ),
      );

  // a typing frame to a peer's door (HaloSendTyping): the private route
  // only, one try, nothing kept. an engine without the call sends nothing
  Future<String> sendTyping(String onion, String line) => _ffiOnIsolate(
    'HaloSendTyping',
    [onion, line],
    wait: const Duration(seconds: 10),
    what: 'typing',
  ).catchError((Object e) => 'error: typing (${e.runtimeType})');

  // burner rooms. every call hands the room's own private key back to the
  // engine, which never keeps it: the key lives in the room row and dies
  // with it.
  ({String priv, String pub})? roomKeygen() {
    final r = engineTakeSecret(
      _lib.lookupFunction<CStrFn, CStrFnDart>('HaloRoomKeygen')(),
    );
    final i = r.indexOf(':');
    if (r.startsWith('error') || i < 0) return null;
    return (priv: r.substring(0, i), pub: r.substring(i + 1));
  }

  String roomFcPk(String priv) {
    final fn = _lib.lookupFunction<OneArgFn, OneArgFnDart>('HaloRoomFcPk');
    final p = priv.toNativeUtf8();
    try {
      return engineTake(fn(p));
    } finally {
      freeSecret(p);
    }
  }

  // a pinned key is reached this way only as the anonymous dev chat's name
  Future<String> roomSend(String priv, String peerPub, String msg) =>
      devGate.roomSend(
        priv,
        peerPub,
        msg,
        out: () =>
            _roomFfiOnIsolate('HaloRoomSend', [
              priv,
              peerPub,
              padRumor(msg),
            ]).timeout(
              const Duration(seconds: 60),
              onTimeout: () => 'error: relay timeout',
            ),
      );

  Future<String> roomSendFirstContact(
    String priv,
    String peerPub,
    String fcPk,
    String msg,
  ) => devGate.roomSendFirstContact(
    priv,
    peerPub,
    fcPk,
    msg,
    out: () =>
        _roomFfiOnIsolate('HaloRoomSendFirstContact', [
          priv,
          peerPub,
          fcPk,
          padRumor(msg),
        ]).timeout(
          const Duration(seconds: 60),
          onTimeout: () => 'error: relay timeout',
        ),
  );

  void roomSubscribeBg(String priv, String peerPub) => _background(
    devGate.roomListen(
      priv,
      peerPub,
      out: () => _roomFfiOnIsolate('HaloRoomSubscribe', [priv, peerPub]),
    ),
    'room listen',
  );
  void roomSubscribeFcBg(String priv) => _background(
    _roomFfiOnIsolate('HaloRoomSubscribeFirstContact', [priv]),
    'room first contact',
  );
  void roomUnsubscribeBg(String pub) => _background(
    _roomFfiOnIsolate('HaloRoomUnsubscribe', [pub]),
    'room unlisten',
  );
  // the same, waited on: what listens again comes after it
  Future<String> roomUnsubscribe(String pub) =>
      _roomFfiOnIsolate('HaloRoomUnsubscribe', [pub]);

  // what a room's addresses kept on disk, gone with the room: its key and
  // its members' keys name every address it had
  void roomForgetBg(String priv, List<String> members) =>
      _background(roomForget(priv, members), 'room forget');
  // the same, waited on: 'ok' once the files are gone
  Future<String> roomForget(String priv, List<String> members) =>
      _roomFfiOnIsolate('HaloRoomForget', [priv, jsonEncode(members)]);

  // one member who left or was taken out: their lane stops, and what their
  // address kept on disk goes
  void roomUnlistenBg(String priv, String peerPub) => _background(
    _roomFfiOnIsolate('HaloRoomUnsubscribeMember', [priv, peerPub]),
    'room unlisten member',
  );

  // what a full shelf left on the peer's address: "mark" lets it go for the
  // runner's next connection or probe, "free" fetches it by id now, "drop"
  // takes it as kept
  Future<String> nostrLetHeld(int ident, String peerXPubHex, String how) =>
      _onPair(
        ident,
        peerXPubHex,
        (pair) => _identFfiOnIsolate('HaloNostrLetHeld', ident, [pair, how]),
      );

  // "mark" for each of the peers, in one call: each with its identity
  Future<String> nostrMarkHeld(List<(int, String)> peers) async =>
      _roomFfiOnIsolate('HaloNostrMarkHeld', [await _identPeers(peers)]);

  // the pinned chats' keys (HaloNostrPinned)
  Future<String> nostrPinned(List<(int, String)> peers) async =>
      _roomFfiOnIsolate('HaloNostrPinned', [await _identPeers(peers)]);

  // the chats on top of the list, the most recent first: their batch goes
  // first at the start
  Future<String> nostrFirstChats(List<(int, String)> peers) async =>
      _roomFfiOnIsolate('HaloNostrFirstChats', [await _identPeers(peers)]);

  // each with its pair's seed when it has one; a peer whose pair is
  // refused is left out
  static Future<String> _identPeers(List<(int, String)> peers) async {
    final out = <Map<String, Object>>[];
    for (final (i, x) in peers) {
      try {
        final pair = await pairArgOf(i, x);
        final (key, seed) = switch (pair.split('.')) {
          [final k, final s] => (k, s),
          _ => (pair, ''),
        };
        out.add({'i': i, 'x': key, if (seed.isNotEmpty) 's': seed});
      } on PairRefused catch (e) {
        dlog('pairs: a peer left out ($e)');
      }
    }
    return jsonEncode(out);
  }

  // no more listening for a peer, and its address's files gone
  void nostrUnsubscribeBg(int ident, String peerXPubHex) => _background(
    _onPair(
      ident,
      peerXPubHex,
      (pair) => _identFfiOnIsolate('HaloNostrUnsubscribe', ident, [pair]),
    ),
    'unlisten',
  );

  // [run] on the pair the containers name for [ident] and [x] now; a pair
  // refused goes nowhere
  static Future<String> _onPair(
    int ident,
    String x,
    Future<String> Function(String pair) run,
  ) async {
    final String pair;
    try {
      pair = await pairArgOf(ident, x);
    } on PairRefused catch (e) {
      dlog('pairs: refused ($e)');
      return 'error: pair refused';
    }
    return run(pair);
  }
}

// a knock left to wait its room's turn: offered again, not an error
class _KnockWaits implements Exception {
  const _KnockWaits();
}

// a stranger's opener that did not file and may later: not acked
class _FirstWaits implements Exception {
  const _FirstWaits();
}

/// the most a last word's padded cipher may be: the engine's lastWordMost
/// (send_hold.go), the same number
const kLastWordMost = 8192;

/// a device pair [arg] the dev gate turns down: one naming a pinned key
/// that is not my identity [ident]. the dev chat has no devices, but the
/// developer's own phone and computers pair like anyone's
bool devPairRefused(int ident, String arg) {
  final x = arg.split('/').first;
  if (!devGate.names(xPub: x)) return false;
  return !(_deviceState?.isMine(ident, x) ?? false);
}

// the listens and unlistens of one engine tag (a device pair's opener
// address, or its seeded pair whatever the seed) run in the order asked, so
// an unlisten never lands after a listen asked behind it
final _deviceTagSteps = <String, Future<void>>{};

void deviceTagStep(int ident, String arg, Future<String> Function() run) =>
    unawaited(deviceTagStepDone(ident, arg, run));

/// as deviceTagStep, done when [run] is
Future<void> deviceTagStepDone(
  int ident,
  String arg,
  Future<String> Function() run,
) {
  final base = arg.split('.').first;
  final k = '$ident $base ${arg.contains('.') ? 'seeded' : 'opener'}';
  final next = (_deviceTagSteps[k] ?? Future<void>.value())
      .then((_) => run())
      .then<void>((r) {
        if (r != 'ok') dlog('device pair listen: $r');
      }, onError: (Object e) => dlog('device pair listen: $e'));
  _deviceTagSteps[k] = next;
  next.whenComplete(() {
    if (identical(_deviceTagSteps[k], next)) _deviceTagSteps.remove(k);
  });
  return next;
}

// a call nobody waits on: what it threw still shows in a debug log
void _background(Future<Object?> call, String where) =>
    unawaited(call.then((_) {}, onError: (Object e) => dlog('$where: $e')));

// one to four string args in, a string out, on its own isolate like every
// other relay call.
Future<String> _roomFfiOnIsolate(String name, List<String> args) {
  return Isolate.run(() {
    final lib = haloLibrary();
    final ptrs = [for (final a in args) a.toNativeUtf8()];
    try {
      switch (ptrs.length) {
        case 1:
          return engineTake(
            lib.lookupFunction<OneArgFn, OneArgFnDart>(name)(ptrs[0]),
          );
        case 2:
          return engineTake(
            lib.lookupFunction<TwoArgFn, TwoArgFnDart>(name)(ptrs[0], ptrs[1]),
          );
        case 3:
          return engineTake(
            lib.lookupFunction<ThreeArgFn, ThreeArgFnDart>(name)(
              ptrs[0],
              ptrs[1],
              ptrs[2],
            ),
          );
        default:
          return engineTake(
            lib.lookupFunction<FourArgFn, FourArgFnDart>(name)(
              ptrs[0],
              ptrs[1],
              ptrs[2],
              ptrs[3],
            ),
          );
      }
    } finally {
      // a room's private key, and what is sent under it
      for (final p in ptrs) {
        freeSecret(p);
      }
    }
  });
}

// a call that names the identity it runs on, then one to three strings
Future<String> _identFfiOnIsolate(String name, int ident, List<String> args) {
  return Isolate.run(() {
    final lib = haloLibrary();
    final ptrs = [for (final a in args) a.toNativeUtf8()];
    try {
      switch (ptrs.length) {
        case 1:
          return engineTake(
            lib.lookupFunction<IdentOneFn, IdentOneFnDart>(name)(
              ident,
              ptrs[0],
            ),
          );
        case 2:
          return engineTake(
            lib.lookupFunction<IdentTwoFn, IdentTwoFnDart>(name)(
              ident,
              ptrs[0],
              ptrs[1],
            ),
          );
        default:
          return engineTake(
            lib.lookupFunction<IdentThreeFn, IdentThreeFnDart>(name)(
              ident,
              ptrs[0],
              ptrs[1],
              ptrs[2],
            ),
          );
      }
    } finally {
      for (final p in ptrs) {
        freeSecret(p);
      }
    }
  });
}

Future<String> _fcSendOnIsolate(
  int ident,
  String peerXPub,
  String fcPk,
  String msg, {
  bool hidden = false,
}) {
  return Isolate.run(() {
    final lib = haloLibrary();
    final fn = lib.lookupFunction<IdentThreeFn, IdentThreeFnDart>(
      hidden ? 'HaloNostrSendFirstContactHidden' : 'HaloNostrSendFirstContact',
    );
    final a = peerXPub.toNativeUtf8();
    final b = fcPk.toNativeUtf8();
    final c = msg.toNativeUtf8();
    try {
      return engineTake(fn(ident, a, b, c));
    } finally {
      malloc.free(a);
      malloc.free(b);
      malloc.free(c);
    }
  });
}

/// the read below, stood in by a test (the handle lookup's registry)
@visibleForTesting
Future<String> Function(String url)? handleFetchForTest;

// one read through the engine's http route, off the ui thread. used for the
// handle lookup, which can wait on tor.
Future<String> _torGetJsonOnIsolate(String url) {
  final stood = handleFetchForTest;
  if (stood != null) return stood(url);
  return Isolate.run(() {
    final lib = haloLibrary();
    final fn = lib.lookupFunction<OneArgFn, OneArgFnDart>('HaloTorGetJSON');
    final u = url.toNativeUtf8();
    try {
      return engineTake(fn(u));
    } finally {
      malloc.free(u);
    }
  });
}

// a pair share off the ui thread: the answer holds the code, so its native
// copy is zeroed
Future<String> _pairOnIsolate(String symbol, String arg) {
  return Isolate.run(() {
    final lib = haloLibrary();
    final fn = lib.lookupFunction<OneArgFn, OneArgFnDart>(symbol);
    final a = arg.toNativeUtf8();
    try {
      return engineTakeSecret(fn(a));
    } finally {
      malloc.free(a);
    }
  });
}

typedef PairHandleFn = Pointer<Utf8> Function(Int64);
typedef PairHandleFnDart = Pointer<Utf8> Function(int);

Future<String> _pairHandleOnIsolate(String symbol, int handle) {
  return Isolate.run(() {
    final lib = haloLibrary();
    final fn = lib.lookupFunction<PairHandleFn, PairHandleFnDart>(symbol);
    return engineTakeSecret(fn(handle));
  });
}

Future<String> _fcSubscribeOnIsolate(int ident, int counter) {
  return Isolate.run(() {
    final lib = haloLibrary();
    final fn = lib.lookupFunction<IdentCounterFn, IdentCounterFnDart>(
      'HaloNostrSubscribeFirstContact',
    );
    return engineTake(fn(ident, counter));
  });
}

/// what a start answers on a client's tor in place of an onion
const kTorClientAddr = 'client';

/// our onion from what a start answered, none on a client's tor
String onionOfStart(String r) => r == kTorClientAddr ? '' : r;

// tor's control port answers fast, but never on the ui thread
Future<String> _torCtlOnIsolate(String symbol) {
  return Isolate.run(() {
    final lib = haloLibrary();
    return engineTake(lib.lookupFunction<CStrFn, CStrFnDart>(symbol)());
  }).timeout(const Duration(seconds: 70), onTimeout: () => 'error: timeout');
}

Future<String> _startListenerOnIsolate(String dataDir) {
  return Isolate.run(() {
    final lib = haloLibrary();
    final fn = lib
        .lookupFunction<
          Pointer<Utf8> Function(Pointer<Utf8>),
          Pointer<Utf8> Function(Pointer<Utf8>)
        >('HaloStartListener');
    final p = dataDir.toNativeUtf8();
    try {
      return engineTake(fn(p));
    } finally {
      malloc.free(p);
    }
  });
}

// one, two or three strings in, one string out, on a background isolate
// with a ceiling so a registry that never answers cannot hold a screen
/// past the engine's own bound on a registry call (engine/handle.go,
/// handleWait): the engine's answer comes back, never a give-up here while
/// a claim may still land
const registryWait = Duration(seconds: 75);

// a check-in's budget, in seconds from its job's start: tor carries by this,
// the boot's listeners are up by this, the relays are kicked by this or not
// at all, and their answers are waited for until this. the tail, about ten
// seconds, and tor's sleep, six at most, follow. the job stops at 170
const kCheckReadyBy = 90;
const kCheckListenedBy = 95;
const kCheckKickBy = 105;
const kCheckLoopBy = 120;
// less than this left before kCheckReadyBy, and tor is not woken at all
const kCheckWakeLeast = Duration(seconds: 5);
// a job older than this is someone else's clock
const kCheckJobOldest = Duration(minutes: 10);

// the helper app mode's engine calls, through whichever engine is in use
class _EngineKnocks implements KnockEngine {
  @override
  Future<String> knockAddresses(String excludeJson) =>
      engine.knockAddresses(excludeJson);
  @override
  Future<String> knockRegister(String itemsJson) =>
      engine.knockRegister(itemsJson);
  @override
  Future<String> knockCheck() => engine.knockCheck();
  @override
  void coverKnocked() => engine.coverRestored();
}

Future<String> _ffiOnIsolate(
  String symbol,
  List<String> args, {
  Duration wait = const Duration(seconds: 45),
  String what = 'registry',
}) {
  return Isolate.run(() {
    final lib = haloLibrary();
    final ps = [for (final a in args) a.toNativeUtf8()];
    try {
      switch (ps.length) {
        case 0:
          return engineTake(lib.lookupFunction<CStrFn, CStrFnDart>(symbol)());
        case 1:
          return engineTake(
            lib.lookupFunction<OneArgFn, OneArgFnDart>(symbol)(ps[0]),
          );
        case 2:
          return engineTake(
            lib.lookupFunction<TwoArgFn, TwoArgFnDart>(symbol)(ps[0], ps[1]),
          );
        default:
          return engineTake(
            lib.lookupFunction<ThreeArgFn, ThreeArgFnDart>(symbol)(
              ps[0],
              ps[1],
              ps[2],
            ),
          );
      }
    } finally {
      for (final p in ps) {
        malloc.free(p);
      }
    }
  }).timeout(wait, onTimeout: () => 'error: $what timeout');
}

// [ident]: the identity a relay send seals on; an onion send has none
Future<String> _sendOnIsolate(
  ({bool nostr, int ident, String a, String b, bool hidden, bool rest}) args,
) {
  return Isolate.run(() {
    final lib = haloLibrary();
    final p1 = args.a.toNativeUtf8();
    final p2 = args.b.toNativeUtf8();
    try {
      if (args.nostr) {
        return engineTake(
          lib.lookupFunction<IdentTwoFn, IdentTwoFnDart>(
            args.hidden ? 'HaloNostrSendHidden' : 'HaloNostrSend',
          )(args.ident, p1, p2),
        );
      }
      if (args.rest) {
        // 2: the rest's place in the door's queue
        return engineTake(
          lib.lookupFunction<IdentTwoFn, IdentTwoFnDart>('HaloSendToAs')(
            2,
            p1,
            p2,
          ),
        );
      }
      final fn = lib.lookupFunction<TwoArgFn, TwoArgFnDart>('HaloSendTo');
      return engineTake(fn(p1, p2));
    } finally {
      malloc.free(p1);
      malloc.free(p2);
    }
  });
}

Future<String> _subscribeOnIsolate(
  int ident,
  String xPub, {
  bool fresh = false,
  bool hidden = false,
}) {
  final name = hidden
      ? (fresh ? 'HaloNostrSubscribeHiddenNew' : 'HaloNostrSubscribeHidden')
      : (fresh ? 'HaloNostrSubscribeNew' : 'HaloNostrSubscribe');
  return Isolate.run(() {
    final lib = haloLibrary();
    final fn = lib.lookupFunction<IdentOneFn, IdentOneFnDart>(name);
    final p = xPub.toNativeUtf8();
    try {
      return engineTake(fn(ident, p));
    } finally {
      malloc.free(p);
    }
  });
}

// the update check's GET: kryfo.app only, on a tor circuit of its own
Future<String> updateGetOnIsolate(String url) {
  return Isolate.run(() {
    final lib = haloLibrary();
    final fn = lib.lookupFunction<OneArgFn, OneArgFnDart>('HaloUpdateGet');
    final p = url.toNativeUtf8();
    try {
      return engineTake(fn(p));
    } finally {
      malloc.free(p);
    }
  });
}

// the same on a computer: over tor in private, straight in balanced
Future<String> pcUpdateGetOnIsolate(String url) {
  return Isolate.run(() {
    final lib = haloLibrary();
    final fn = lib.lookupFunction<OneArgFn, OneArgFnDart>('HaloPcUpdateGet');
    final p = url.toNativeUtf8();
    try {
      return engineTake(fn(p));
    } finally {
      malloc.free(p);
    }
  });
}

Future<String> torStrictGetOnIsolate(String url) {
  return Isolate.run(() {
    final lib = haloLibrary();
    final fn = lib.lookupFunction<OneArgFn, OneArgFnDart>('HaloTorGetStrict');
    final p = url.toNativeUtf8();
    try {
      return engineTake(fn(p));
    } finally {
      malloc.free(p);
    }
  });
}

HaloEngine _engine = HaloEngine();

/// whether a key is a hidden chat's, as the app's vault cards say: its
/// sends go on the chat's own lane (HaloNostrSendHidden). the app state
/// sets it
bool Function(String xPub) hiddenSendPeer = (_) => false;

// a kill, as the tests stand one in: called before each bridge key write
@visibleForTesting
void Function(String key)? bridgeWriteTap;
HaloEngine get engine => _engine;

// tests stand a spy in for the engine, which needs the native library
@visibleForTesting
void useEngineForTest(HaloEngine e) => _engine = e;
