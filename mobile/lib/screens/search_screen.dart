// SPDX-License-Identifier: GPL-3.0-or-later
// search across every chat: names first, then messages grouped by chat,
// the matched words lit in amber. messages are read from this phone's own
// encrypted database; nothing is asked of anyone.
import 'dart:async';
import 'dart:math' as math;
import 'dart:io';
import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart' show kDebugMode, mapEquals;
import 'package:path_provider/path_provider.dart';

import '../contact_name.dart';
import '../dlog.dart';
import '../find_name.dart';
import '../handle_search.dart';
import '../l10n/dates.dart';
import '../l10n/l10n.dart';
import '../l10n/numbers.dart';
import '../main.dart' hide live;
import '../widgets/sealed_picture.dart';
import 'group_info_screen.dart' show endedLine;
import '../polls.dart';
import '../quiet_wait.dart';
import '../rooms.dart';
import '../search.dart';
import '../text_fold.dart';
import '../theme.dart';
import '../widgets/decode_px.dart';
import '../widgets/ease_size.dart';
import '../widgets/halo_bar.dart';
import '../widgets/halo_hero.dart';
import '../widgets/halo_sheet.dart';
import '../widgets/sheet_handle.dart';
import '../widgets/group_face.dart';
import '../widgets/kryfo_avatar.dart';
import '../widgets/media_bubbles.dart' show mediaTileLabel;
import '../widgets/notice_banner.dart';
import '../widgets/motion.dart' show kHouseCurve, kHouseTime, motionStill;
import '../widgets/swap.dart' show RiseSwap;
import '../widgets/poll_card.dart' show pollGlyph;
import '../widgets/press_scale.dart';
import '../widgets/stroke_icon.dart';
import 'chat_door.dart';
import '../widgets/written_field.dart';
import '../bidi_safe.dart';
import '../devchat/dev_key.dart' show isDevChat;
import '../devchat/support.dart' show SupportChat;
import '../widgets/dev_avatar.dart';
import '../msg_order.dart' show rowWrittenAt;
import '../widgets/shift_tap_guard.dart';
import '../voice_format.dart' show isVoiceName;
import '../desktop/desktop_mode.dart' show onDesktop;
import '../wide/read_width.dart' show DeskPage, kDeskTile;

/// home's search button grows into the field here
const kSearchHero = 'home-search';

const searchGlyph = [
  'M11 4a7 7 0 1 0 0 14a7 7 0 1 0 0-14z',
  'M16.5 16.5L21 21',
];

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _Hit {
  final String uid;
  final String text;
  final bool out;
  final String sender;
  final DateTime when;
  final String? mediaPath;
  final String? fileName;
  final bool poll;
  final bool video;
  const _Hit({
    required this.uid,
    required this.text,
    required this.out,
    required this.sender,
    required this.when,
    this.mediaPath,
    this.fileName,
    this.poll = false,
    this.video = false,
  });
}

class _Chat {
  final String? groupId;
  final String? peer;
  final String name;
  final int? avatar;
  final List<_Hit> hits = [];
  // matches in a chat that keeps its messages to itself, counted only
  int kept = 0;
  _Chat({this.groupId, this.peer, required this.name, this.avatar});
}

class _Name {
  final String? groupId;
  final String? peer;
  final String name;
  final String sub;
  final int? avatar;
  const _Name({
    this.groupId,
    this.peer,
    required this.name,
    required this.sub,
    this.avatar,
  });
}

class _SearchScreenState extends State<SearchScreen> {
  final _ctrl = TextEditingController();
  final _focus = FocusNode();
  SearchKind _kind = SearchKind.all;
  // the kind the rows on screen were found for. a new filter keeps the old
  // rows in their own layout until its own land, then fades once
  SearchKind _shown = SearchKind.all;
  Timer? _wait;
  int _stamp = 0;
  bool _done = false;
  List<_Name> _names = const [];
  List<_Chat> _chats = const [];
  // people: asked of the registry only on @ or a tap, never on a word
  // someone looks for in their own chats
  Timer? _peopleWait;
  String? _peopleAsked;
  bool _peopleBusy = false;
  List<PublicHandle> _people = const [];
  PeopleError _peopleErr = PeopleError.none;
  // an ask past [peopleSlowAfter] says it is still on its way: over a cold
  // circuit it can take most of a minute
  bool _peopleSlow = false;
  Timer? _peopleSlowTimer;
  static const peopleSlowAfter = Duration(seconds: 10);
  // tor as last seen: people search waits for it, never goes round
  bool _torUp = appState.registryReady;

  @override
  void initState() {
    super.initState();
    _ctrl.addListener(_changed);
    _focus.addListener(() => setState(() {}));
    appState.addListener(_torMoved);
  }

  // tor back: what it could not ask before is asked again
  void _torMoved() {
    final up = appState.registryReady;
    if (up == _torUp || !mounted) return;
    setState(() => _torUp = up);
    final q = peopleQuery(_ctrl.text);
    if (up &&
        q != null &&
        _peopleAsked == q &&
        !_peopleBusy &&
        _peopleErr != PeopleError.none) {
      _askPeople();
    }
  }

  bool _focusAsked = false;
  // the field had the keyboard as the page began to close
  bool _wasOn = false;
  // what is around the field: in once the page has covered home, out
  // before it uncovers it again, so the two never show through each other
  CurvedAnimation? _around;

  Widget _in(Widget child, bool still) {
    final a = _around;
    if (still || a == null) return child;
    return FadeTransition(opacity: a, child: child);
  }

  // the keyboard comes up once the field has landed, not during the flight
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_focusAsked) return;
    _focusAsked = true;
    final route = ModalRoute.of(context);
    final a = route?.animation;
    if (a != null) {
      _around = CurvedAnimation(
        parent: a,
        curve: const Interval(0.35, 1, curve: Curves.easeOutCubic),
        reverseCurve: const Interval(0.45, 1, curve: Curves.easeInCubic),
      );
    }
    // a page pushed is laid out offstage first, for the flights to measure,
    // and its animation reads as done then though it has not begun
    if (a == null || (a.isCompleted && !route!.offstage)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _focus.requestFocus();
      });
      return;
    }
    void go(AnimationStatus st) {
      if (st != AnimationStatus.completed) return;
      a.removeStatusListener(go);
      if (mounted) _focus.requestFocus();
    }

    a.addStatusListener(go);
  }

  @override
  void dispose() {
    _around?.dispose();
    appState.removeListener(_torMoved);
    _wait?.cancel();
    _peopleWait?.cancel();
    _peopleSlowTimer?.cancel();
    _ctrl.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _changed() {
    _wait?.cancel();
    _wait = Timer(const Duration(milliseconds: 110), _run);
    _peopleWait?.cancel();
    final t = _ctrl.text;
    if (_asksAlone(t) && peopleQuery(t) != null) {
      _peopleWait = Timer(
        findNameNew ? kFindNameWait : const Duration(milliseconds: 600),
        _askPeople,
      );
    }
    setState(() {});
  }

  // people asked once the typing rests, without a tap: on @ as today, and
  // with find by @name on any word too (findNameOnWords) and under People
  bool _asksAlone(String t) {
    if (!findNameNew) return looksLikePerson(t);
    if (_kind == SearchKind.people) return true;
    if (_kind != SearchKind.all) return false;
    return looksLikePerson(t) || findNameOnWords;
  }

  Future<void> _askPeople() async {
    final q = peopleQuery(_ctrl.text);
    if (q == null || (_peopleBusy && _peopleAsked == q)) return;
    _peopleSlowTimer?.cancel();
    // tor not up: nothing goes out, nor another way. the line says how to
    // add someone meanwhile
    if (!appState.registryReady) {
      setState(() {
        _torUp = false;
        _peopleAsked = q;
        _peopleBusy = false;
        _peopleSlow = false;
        _people = const [];
        _peopleErr = PeopleError.offline;
      });
      return;
    }
    _peopleSlowTimer = Timer(peopleSlowAfter, () {
      if (mounted && _peopleAsked == q) setState(() => _peopleSlow = true);
    });
    setState(() {
      _peopleAsked = q;
      _peopleBusy = true;
      _peopleSlow = false;
    });
    // find by @name: the exact name beside the listed ones, so a name that
    // is not listed is found when typed in full. never a browse of those
    final ex = findNameNew ? exactName(_ctrl.text) : null;
    final both = await Future.wait<Object?>([
      searchPeople(q, _peoplePost),
      if (ex != null) lookupNameExact(ex),
    ]);
    if (!mounted || _peopleAsked != q) return;
    final r = both[0] as ({List<PublicHandle> people, PeopleError error});
    final exact = both.length > 1
        ? (both[1] as ({PublicHandle? who, PeopleError error})).who
        : null;
    _peopleSlowTimer?.cancel();
    setState(() {
      _peopleBusy = false;
      _peopleSlow = false;
      _people = exactFirst(exact, r.people);
      _peopleErr = exact != null ? PeopleError.none : r.error;
    });
  }

  // debug builds only: a canned answer from app_flutter/people_fixture.json.
  // a release build has only the tor request. a quiet session asks as the
  // everyday one does (kDecoyLooksUp), or answers as adding by handle does
  Future<String> _peoplePost(String url, String body) async {
    final stood = peoplePostForTest;
    if (stood != null) return stood(url, body);
    if (sessionQuiet && !kDecoyLooksUp) {
      return unreachedLater(kRegistryNotReached);
    }
    if (kDebugMode) {
      final dir = await getApplicationDocumentsDirectory();
      final f = File('${dir.path}/people_fixture.json');
      if (await f.exists()) {
        await Future.delayed(const Duration(milliseconds: 700));
        return f.readAsString();
      }
    }
    // the decoy on a lane of its own, never the everyday one's circuits;
    // each everyday search on a circuit of its own
    return sessionQuiet
        ? engine.decoyTorPost(url, body)
        : engine.searchPost(url, body);
  }

  void _openPerson(PublicHandle p) {
    HapticFeedback.selectionClick();
    _focus.unfocus();
    showHaloSheet<void>(context, builder: (_) => _PersonSheet(p: p));
  }

  void _pick(SearchKind k) {
    if (k == _kind) return;
    HapticFeedback.selectionClick();
    setState(() => _kind = k);
    _run();
    final t = _ctrl.text;
    if (k == SearchKind.people &&
        peopleQuery(t) != null &&
        _peopleAsked != peopleQuery(t)) {
      _askPeople();
    }
  }

  String _nameOfPeer(String id) {
    if (isDevChat(id)) return l10n.devRowTitle;
    for (final c in appState.contacts) {
      if (c.haloId == id) return contactName(id, c.nickname).main;
    }
    final s = _supportNow[id];
    if (s != null) return contactName(id, s.nickname).main;
    return looksLikeRoomKey(id) ? roomTag(id) : id;
  }

  // the inbox's chats, out of the contacts: read once a search begins
  Future<List<SupportChat>>? _supportRead;
  Map<String, SupportChat> _supportNow = const {};

  Future<List<SupportChat>> _support() {
    if (!appState.devInbox) return Future.value(const []);
    return _supportRead ??= session.support.list().catchError((Object e) {
      dlog('search: inbox ${e.runtimeType}');
      return const <SupportChat>[];
    });
  }

  int? _faceOf(String id) {
    for (final c in appState.contacts) {
      if (c.haloId == id) return c.avatar;
    }
    return null;
  }

  Future<void> _run() async {
    final q = _ctrl.text;
    final kind = _kind;
    final my = ++_stamp;
    // people: contacts by name or words, no messages
    if (kind == SearchKind.people) {
      final bare = q.trim().startsWith('@') ? q.trim().substring(1) : q;
      setState(() {
        _names = [
          if (fold(bare.trim()).isNotEmpty)
            for (final c in appState.contacts)
              if (!c.blocked && contactMatches(bare, c.haloId, c.nickname))
                _Name(
                  peer: c.haloId,
                  name: contactName(c.haloId, c.nickname).main,
                  sub: c.haloId,
                  avatar: c.avatar,
                ),
        ];
        _chats = const [];
        _done = true;
        _shown = kind;
      });
      return;
    }
    final match = ftsMatch(q);
    if (match == null && kind == SearchKind.all) {
      setState(() {
        _names = const [];
        _chats = const [];
        _done = false;
        _shown = kind;
      });
      return;
    }
    final sw = Stopwatch()..start();
    final rows = await session.searchMessages(match, kind);
    final support = await _support();
    if (!mounted || my != _stamp) return;
    _supportNow = {for (final c in support) c.haloId: c};
    // names: chats and contacts whose name holds what was typed
    final names = <_Name>[];
    final needle = fold(q.trim());
    if (needle.isNotEmpty && kind == SearchKind.all) {
      final now = DateTime.now().millisecondsSinceEpoch;
      for (final g in appState.groups) {
        if (nameMatches(q, g.name)) {
          names.add(
            _Name(
              groupId: g.groupId,
              name: g.name,
              // an ended group's line in place of a count, and a room not
              // let in yet has no members to count
              sub: g.ended
                  ? endedLine((at: 0, by: g.endedBy!))
                  : switch (roomJoinState(
                      g.expiresAt == null ? null : g.joiningAt,
                      now,
                    )) {
                      RoomJoin.waiting || RoomJoin.silent
                          when appState.roomFull(g.groupId) =>
                        l10n.roomJoinFullShort,
                      RoomJoin.waiting => l10n.roomJoinWaitingToJoin,
                      RoomJoin.silent => l10n.roomJoinNotAnswering,
                      RoomJoin.live => l10n.homeMembers(g.memberCount),
                    },
            ),
          );
        }
      }
      // the developer chat is found by his name, in every language, and
      // archived chats are found like the rest
      final dev = appState.devRow;
      if (dev != null &&
          (nameMatches(q, l10n.devName) || nameMatches(q, l10n.devRowTitle))) {
        names.add(
          _Name(
            peer: dev.chatId,
            name: l10n.devRowTitle,
            sub: dev.archived ? l10n.homeArchived : l10n.devPinned,
          ),
        );
      }
      for (final c in appState.contacts) {
        if (c.blocked) continue;
        if (contactMatches(q, c.haloId, c.nickname)) {
          names.add(
            _Name(
              peer: c.haloId,
              name: contactName(c.haloId, c.nickname).main,
              sub: c.haloId,
              avatar: c.avatar,
            ),
          );
        }
      }
      // the inbox's chats, kept out of the contacts
      for (final c in support) {
        if (!contactMatches(q, c.haloId, c.nickname)) continue;
        names.add(
          _Name(
            peer: c.haloId,
            name: contactName(c.haloId, c.nickname).main,
            sub: c.nickname == null ? l10n.supportTitle : c.haloId,
          ),
        );
      }
    }
    final byChat = <String, _Chat>{};
    final groupName = {for (final g in appState.groups) g.groupId: g.name};
    for (final r in rows) {
      final gid = r['group_id'] as String?;
      final peer = r['peer_id'] as String;
      final out = r['direction'] == 'out';
      final key = gid != null ? 'g:$gid' : 'c:$peer';
      final chat = byChat.putIfAbsent(
        key,
        () => gid != null
            ? _Chat(groupId: gid, name: groupName[gid] ?? '')
            : _Chat(peer: peer, name: _nameOfPeer(peer), avatar: _faceOf(peer)),
      );
      // a chat that blocks screenshots, or a room, which always does,
      // shows none of itself here: only how many matched
      if (gid == null
          ? appState.shotsBlocksChat(peer)
          : appState.shotsBlocksGroup(gid)) {
        chat.kept++;
        continue;
      }
      final fileName = r['file_name'] as String?;
      final poll = PollSpec.parse(r['poll']);
      final plain = (r['plaintext'] as String?) ?? '';
      chat.hits.add(
        _Hit(
          uid: r['msg_uid'] as String? ?? '',
          // a poll can be found by an answer: the answers are shown too,
          // so the word that matched is there to be lit
          text: poll == null ? plain : '$plain  ·  ${poll.options.join(' · ')}',
          out: out,
          sender: out ? l10n.groupChatYou : _nameOfPeer(peer),
          when: DateTime.fromMillisecondsSinceEpoch(rowWrittenAt(r)),
          mediaPath: r['media_path'] as String?,
          fileName: isVoiceName(fileName) ? null : fileName,
          poll: poll != null,
          video:
              fileName != null &&
              videoExts.any((e) => fileName.toLowerCase().endsWith('.$e')),
        ),
      );
    }
    dlog('search: ${sw.elapsedMilliseconds}ms, ${rows.length} rows');
    setState(() {
      _names = names;
      _chats = byChat.values
          .where((c) => c.hits.isNotEmpty || c.kept > 0)
          .toList();
      _done = true;
      _shown = kind;
    });
  }

  Future<void> _open({String? groupId, String? peer, String? uid}) async {
    HapticFeedback.selectionClick();
    _focus.unfocus();
    await openChatAt(context, groupId: groupId, peer: peer, uid: uid);
  }

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.of(context).disableAnimations;
    final q = _ctrl.text;
    final Widget body;
    final String bodyKey;
    final pq = _shown == SearchKind.all || _shown == SearchKind.people
        ? peopleQuery(q)
        : null;
    final short =
        findNameNew &&
        pq == null &&
        (looksLikePerson(q) || _shown == SearchKind.people) &&
        tooShortToAsk(q);
    final people = short
        ? _People(
            query: '',
            asked: true,
            busy: false,
            short: true,
            people: const [],
            error: PeopleError.none,
            onAsk: () {},
            onOpen: _openPerson,
            onAdd: () {},
          )
        : pq == null
        ? null
        : _People(
            auto: _asksAlone(q),
            query: pq,
            asked: _peopleAsked == pq,
            busy: _peopleBusy,
            // the slow line speaks of tor: fast asks the registry straight
            slow: _peopleSlow && appState.sendMode == 'private',
            torDown: !_torUp,
            people: _people,
            error: _peopleErr,
            onAsk: _askPeople,
            onOpen: _openPerson,
            onAdd: () {
              HapticFeedback.selectionClick();
              _focus.unfocus();
              showAddContact(context);
            },
          );
    if ((ftsMatch(q) == null && _kind == SearchKind.all) ||
        (_kind == SearchKind.people && q.trim().replaceAll('@', '').isEmpty)) {
      body = const _Intro();
      bodyKey = 'intro';
    } else if (_done && _names.isEmpty && _chats.isEmpty && people == null) {
      body = const _Nothing();
      bodyKey = 'nothing';
    } else {
      body = _Results(
        names: _names,
        chats: _chats,
        query: q,
        kind: _shown,
        onOpen: _open,
        people: people,
        peopleFirst: looksLikePerson(q) && _shown != SearchKind.people,
      );
      bodyKey = 'r$_shown';
    }
    return PopScope(
      onPopInvokedWithResult: (popped, _) {
        if (!popped) return;
        // the keyboard goes down as the field shrinks back
        _wasOn = _focus.hasFocus;
        _focus.unfocus();
      },
      child: Scaffold(
        backgroundColor: HaloColors.surface,
        body: DeskPage(
          child: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(4, 8, 16, 6),
                  child: Row(
                    children: [
                      _in(
                        IconButton(
                          tooltip: l10n.commonBack,
                          onPressed: () => Navigator.of(context).maybePop(),
                          icon: StrokeIcon(
                            const ['M15 5l-7 7l7 7'],
                            size: 22,
                            color: HaloColors.text,
                            pointing: true,
                          ),
                        ),
                        still,
                      ),
                      Expanded(
                        child: HeroMode(
                          enabled: !still,
                          child: HaloHero(
                            tag: kSearchHero,
                            createRectTween: _straight,
                            // a still copy flies: a live field built in the
                            // flight takes the focus with it and leaves the
                            // keyboard deaf. on the way back it keeps what was
                            // typed and the amber edge until it shrinks away
                            flightShuttleBuilder: (_, a, way, _, _) {
                              final back = way == HeroFlightDirection.pop;
                              return _Flight(
                                t: a,
                                query: back ? _ctrl.text : '',
                                focused: back && _wasOn,
                              );
                            },
                            child: Material(
                              type: MaterialType.transparency,
                              child: _Field(ctrl: _ctrl, focus: _focus),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                _in(SearchFilters(kind: _kind, onPick: _pick), still),
                _in(const _FillLine(), still),
                Expanded(
                  child: _in(
                    AnimatedSwitcher(
                      duration: Duration(milliseconds: still ? 0 : 200),
                      switchInCurve: Curves.easeOutCubic,
                      switchOutCurve: Curves.easeInCubic,
                      transitionBuilder: (c, a) => FadeTransition(
                        opacity: a,
                        child: SlideTransition(
                          position: Tween(
                            begin: const Offset(0, 0.015),
                            end: Offset.zero,
                          ).animate(a),
                          child: c,
                        ),
                      ),
                      child: KeyedSubtree(key: ValueKey(bodyKey), child: body),
                    ),
                    still,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// home's door into search: a round button the field grows out of, and
/// shrinks back into. with reduced motion the page only fades
class SearchDoor extends StatelessWidget {
  final VoidCallback onTap;
  const SearchDoor({super.key, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return PressScale(
      label: l10n.searchHint,
      scale: 0.9,
      onTap: onTap,
      // a full finger's room around the round button, which lines up with
      // the ones beside it
      child: SizedBox(
        width: kDoorBox,
        height: kDoorBox,
        child: Align(
          alignment: Alignment.topCenter,
          child: HeroMode(
            enabled: !motionStill(context),
            child: HaloHero(
              tag: kSearchHero,
              createRectTween: _straight,
              child: SizedBox(
                width: kDoorRound,
                height: kDoorRound,
                child: _Morph(t: 0),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// the round button, and the room it takes to be tapped
const kDoorRound = 38.0;
const kDoorBox = 48.0;

// the field grows along a straight line from the button, not on an arc
Tween<Rect?> _straight(Rect? a, Rect? b) => RectTween(begin: a, end: b);

/// the flying field, redrawn as the flight runs
class _Flight extends StatelessWidget {
  final Animation<double> t;
  final String query;
  final bool focused;
  const _Flight({required this.t, required this.query, required this.focused});
  @override
  Widget build(BuildContext context) {
    return Material(
      key: const ValueKey('search-flight'),
      type: MaterialType.transparency,
      child: AnimatedBuilder(
        animation: t,
        builder: (_, _) => _Morph(t: t.value, query: query, focused: focused),
      ),
    );
  }
}

/// the round button at 0, the field at 1, anything between in the flight.
/// the glass keeps its place at the start; the words come in over the last
/// half, once there is room for them
class _Morph extends StatelessWidget {
  final double t;
  final String query;
  final bool focused;
  const _Morph({required this.t, this.query = '', this.focused = false});
  @override
  Widget build(BuildContext context) {
    final f = t.clamp(0.0, 1.0);
    final edge = focused
        ? HaloColors.amber.withValues(alpha: 0.7)
        : HaloColors.line;
    final words = Curves.easeOut.transform(((f - 0.5) * 2).clamp(0.0, 1.0));
    final typed = query.isNotEmpty;
    return LayoutBuilder(
      builder: (context, box) {
        final w = box.maxWidth;
        // where the field's own row puts its words and its clear button
        final room = math.max(0.0, w - _wordsStart - _wordsEnd);
        return DecoratedBox(
          decoration: BoxDecoration(
            // solid from the start: the round button sits on the page's
            // own colour, and nothing under the flight shows through it
            color: f == 0
                ? null
                : Color.lerp(HaloColors.surface, HaloColors.surface2, f),
            borderRadius: BorderRadius.circular(
              lerpDouble(kDoorRound / 2, _fieldRadius, f)!,
            ),
            border: Border.all(
              color: Color.lerp(HaloColors.line2, edge, f)!,
              width: lerpDouble(1.4, focused ? 1 : 0.6, f)!,
            ),
          ),
          child: ClipRect(
            child: Stack(
              children: [
                PositionedDirectional(
                  start: lerpDouble((kDoorRound - 18) / 2, _glassStart, f)!,
                  top: 0,
                  bottom: 0,
                  child: Center(
                    child: StrokeIcon(
                      searchGlyph,
                      size: 18,
                      color: Color.lerp(
                        HaloColors.text2,
                        focused ? HaloColors.amber : HaloColors.text2,
                        f,
                      )!,
                      stroke: 1.7,
                    ),
                  ),
                ),
                if (words > 0 && room > 0)
                  PositionedDirectional(
                    start: _wordsStart,
                    width: room,
                    top: 0,
                    bottom: 0,
                    child: Opacity(
                      opacity: words,
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Text(
                          typed ? query : l10n.searchHint,
                          maxLines: 1,
                          softWrap: false,
                          overflow: TextOverflow.ellipsis,
                          textDirection: typed ? writtenDir(query) : null,
                          style: typed
                              ? HaloType.sans(size: 15, color: HaloColors.text)
                              : HaloType.sans(size: 14, color: HaloColors.text),
                        ),
                      ),
                    ),
                  ),
                if (typed && words > 0 && w > _wordsStart + _wordsEnd)
                  PositionedDirectional(
                    end: _fieldEnd,
                    top: 0,
                    bottom: 0,
                    child: Opacity(opacity: words, child: const _ClearGlyph()),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// the field's measures, shared with the flight so the landing does not jump
const _fieldRadius = 14.0;
const _fieldStart = 12.0;
const _fieldEnd = 4.0;
const _edge = 0.6;
const _glassStart = _fieldStart + _edge;
const _wordsStart = _glassStart + 18 + 10;
// the clear button: 16 and 8 either side
const _wordsEnd = _fieldEnd + _edge + 32;

class _ClearGlyph extends StatelessWidget {
  const _ClearGlyph();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: StrokeIcon(
        const ['M7 7l10 10', 'M17 7L7 17'],
        size: 16,
        color: HaloColors.text2,
        stroke: 1.6,
      ),
    );
  }
}

class _Field extends StatelessWidget {
  final TextEditingController ctrl;
  final FocusNode focus;
  const _Field({required this.ctrl, required this.focus});
  @override
  Widget build(BuildContext context) {
    final on = focus.hasFocus;
    final hasText = ctrl.text.isNotEmpty;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      height: 44,
      padding: const EdgeInsetsDirectional.only(
        start: _fieldStart,
        end: _fieldEnd,
      ),
      decoration: BoxDecoration(
        color: HaloColors.surface2,
        borderRadius: BorderRadius.circular(_fieldRadius),
        border: Border.all(
          color: on ? HaloColors.amber.withValues(alpha: 0.7) : HaloColors.line,
          width: on ? 1 : _edge,
        ),
      ),
      child: Row(
        children: [
          StrokeIcon(
            searchGlyph,
            size: 18,
            color: on ? HaloColors.amber : HaloColors.text2,
            stroke: 1.7,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: WrittenDir(
              controller: ctrl,
              builder: (dir) => ShiftTapGuard(
                controller: ctrl,
                child: TextField(
                  textDirection: dir,
                  inputFormatters: const [UnmarkedInput()],
                  controller: ctrl,
                  enableIMEPersonalizedLearning: false,
                  focusNode: focus,
                  textInputAction: TextInputAction.search,
                  style: HaloType.sans(size: 15, color: HaloColors.text),
                  cursorColor: HaloColors.amber,
                  decoration: InputDecoration(
                    isDense: true,
                    border: InputBorder.none,
                    hintText: l10n.searchHint,
                    hintStyle: HaloType.sans(size: 14, color: HaloColors.text2),
                  ),
                ),
              ),
            ),
          ),
          AnimatedOpacity(
            opacity: hasText ? 1 : 0,
            duration: const Duration(milliseconds: 140),
            child: IgnorePointer(
              ignoring: !hasText,
              child: PressScale(
                label: l10n.searchClear,
                onTap: ctrl.clear,
                child: const _ClearGlyph(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// the kinds to look in. the amber pill slides from the kind that was on to
// the one picked, on the house spring. reduced motion: no animation
class SearchFilters extends StatefulWidget {
  final SearchKind kind;
  final ValueChanged<SearchKind> onPick;
  const SearchFilters({super.key, required this.kind, required this.onPick});
  @override
  State<SearchFilters> createState() => _SearchFiltersState();
}

class _SearchFiltersState extends State<SearchFilters> {
  final _row = GlobalKey();
  final _keys = {for (final k in SearchKind.values) k: GlobalKey()};
  // where each chip sits in the row, once laid out
  Map<SearchKind, Rect> _at = const {};

  void _measure() {
    if (!mounted) return;
    final row = _row.currentContext?.findRenderObject() as RenderBox?;
    if (row == null || !row.hasSize) return;
    final at = <SearchKind, Rect>{};
    for (final e in _keys.entries) {
      final box = e.value.currentContext?.findRenderObject() as RenderBox?;
      if (box == null || !box.hasSize) continue;
      at[e.key] = box.localToGlobal(Offset.zero, ancestor: row) & box.size;
    }
    if (!mapEquals(at, _at)) setState(() => _at = at);
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
    final still = MediaQuery.of(context).disableAnimations;
    final kind = widget.kind;
    final items = [
      (SearchKind.all, l10n.searchFilterAll),
      if (findNameNew) (SearchKind.people, l10n.searchPeople),
      (SearchKind.photos, l10n.searchFilterPhotos),
      (SearchKind.videos, l10n.searchFilterVideos),
      (SearchKind.files, l10n.searchFilterFiles),
      (SearchKind.links, l10n.searchFilterLinks),
    ];
    final pill = _at[kind];
    return SizedBox(
      height: 46,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        child: Stack(
          key: _row,
          children: [
            if (pill != null)
              TweenAnimationBuilder<Rect?>(
                tween: RectTween(end: pill),
                duration: still ? Duration.zero : kHouseTime,
                curve: kHouseCurve,
                builder: (_, r, _) => Positioned.fromRect(
                  rect: r ?? pill,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: HaloColors.amber,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),
            Row(
              children: [
                for (final (k, label) in items) ...[
                  Semantics(
                    button: true,
                    selected: k == kind,
                    label: label,
                    excludeSemantics: true,
                    onTap: () => widget.onPick(k),
                    child: PressScale(
                      key: _keys[k],
                      scale: 0.94,
                      haptic: false,
                      onTap: () => widget.onPick(k),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        curve: Curves.easeOutCubic,
                        height: 34,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          // the pill behind is the picked one's fill, once
                          // it knows where the chips are
                          color: k == kind
                              ? (pill == null
                                    ? HaloColors.amber
                                    : HaloColors.amber.withValues(alpha: 0))
                              : HaloColors.surface2,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: k == kind
                                ? HaloColors.amber
                                : HaloColors.line,
                            width: 0.6,
                          ),
                        ),
                        child: AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 180),
                          style: HaloType.sans(
                            size: 13,
                            weight: k == kind
                                ? FontWeight.w600
                                : FontWeight.w400,
                            color: k == kind
                                ? HaloColors.onAmber
                                : HaloColors.text,
                          ),
                          child: Text(label),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// while an older history is still going into the index
class _FillLine extends StatelessWidget {
  const _FillLine();
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<({int at, int to})>(
      valueListenable: searchFill,
      builder: (_, fill, _) {
        final p = shownSearchFill(fill);
        final filling = p.to > 0 && p.at < p.to;
        final share = p.to == 0 ? 1.0 : p.at / p.to;
        return EaseSize(
          duration: const Duration(milliseconds: 220),
          child: !filling
              ? const SizedBox(width: double.infinity)
              : Padding(
                  padding: const EdgeInsets.fromLTRB(20, 2, 20, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.searchFilling(percent(share)),
                        style: HaloType.mono(size: 10, color: HaloColors.text),
                      ),
                      const SizedBox(height: 5),
                      HaloBar(value: share, height: 3),
                    ],
                  ),
                ),
        );
      },
    );
  }
}

class _Intro extends StatelessWidget {
  const _Intro();
  @override
  Widget build(BuildContext context) {
    return _Centre(
      glyph: searchGlyph,
      title: l10n.searchIntroTitle,
      line: l10n.searchIntroLineShown,
    );
  }
}

class _Nothing extends StatelessWidget {
  const _Nothing();
  @override
  Widget build(BuildContext context) {
    return _Centre(
      glyph: const ['M11 4a7 7 0 1 0 0 14a7 7 0 1 0 0-14z', 'M8.5 11h5'],
      title: l10n.searchNothing,
      line: l10n.searchNothingLine,
    );
  }
}

class _Centre extends StatelessWidget {
  final List<String> glyph;
  final String title;
  final String line;
  const _Centre({required this.glyph, required this.title, required this.line});
  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.of(context).disableAnimations;
    return Align(
      alignment: const Alignment(0, -0.35),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // the glyph pops in on the house spring, once
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: still ? Duration.zero : kHouseTime,
              curve: kHouseCurve,
              builder: (_, v, child) => Transform.scale(
                scale: still ? 1 : 0.6 + 0.4 * v,
                child: child,
              ),
              child: Container(
                width: 64,
                height: 64,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: HaloColors.amberSoft,
                ),
                child: StrokeIcon(
                  glyph,
                  size: 28,
                  color: HaloColors.amber,
                  stroke: 1.6,
                ),
              ),
            ),
            const SizedBox(height: 18),
            Text(
              title,
              textAlign: TextAlign.center,
              style: HaloType.serif(size: 22, color: HaloColors.text),
            ),
            const SizedBox(height: 8),
            Text(
              line,
              textAlign: TextAlign.center,
              style: HaloType.sans(
                size: 13,
                color: HaloColors.text,
                height: 1.45,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Label extends StatelessWidget {
  final String text;
  const _Label(this.text);
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.fromSTEB(20, 14, 20, 8),
    // the house section heading, as over home's chats
    child: Text(
      text,
      style: HaloType.mono(
        size: 10,
        color: HaloColors.text,
        weight: FontWeight.w500,
        letter: 0.14,
      ),
    ),
  );
}

class _Results extends StatelessWidget {
  final List<_Name> names;
  final List<_Chat> chats;
  final String query;
  final SearchKind kind;
  final Future<void> Function({String? groupId, String? peer, String? uid})
  onOpen;
  final Widget? people;
  final bool peopleFirst;
  const _Results({
    required this.names,
    required this.chats,
    required this.query,
    required this.kind,
    required this.onOpen,
    this.people,
    this.peopleFirst = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      children: [
        if (peopleFirst && people != null) people!,
        if (names.isNotEmpty) ...[
          _Label(
            kind == SearchKind.people ? l10n.restoreContacts : l10n.searchChats,
          ),
          for (final n in names)
            _NameRow(
              n: n,
              query: query,
              onTap: () => onOpen(groupId: n.groupId, peer: n.peer),
            ),
        ],
        if (chats.isNotEmpty) ...[
          _Label(l10n.searchMessages),
          for (final c in chats)
            _ChatBlock(
              key: ValueKey('${c.groupId ?? c.peer}'),
              chat: c,
              query: query,
              kind: kind,
              onOpen: onOpen,
            ),
        ],
        if (!peopleFirst && people != null) people!,
      ],
    );
  }
}

// the people section: a row that asks, then what came back
class _People extends StatelessWidget {
  final String query;
  final bool asked;
  final bool busy;
  // still asking past the wait a warm circuit takes
  final bool slow;
  // tor cannot carry it: a plain line in place of a wait or an error
  final bool torDown;
  final List<PublicHandle> people;
  final PeopleError error;
  final VoidCallback onAsk;
  final ValueChanged<PublicHandle> onOpen;
  // the qr and link ways in
  final VoidCallback onAdd;
  // asked once the typing rests (find by @name): a wait, never the tap row
  final bool auto;
  // too short to ask yet
  final bool short;
  const _People({
    this.auto = false,
    this.short = false,
    required this.query,
    required this.asked,
    required this.busy,
    this.slow = false,
    this.torDown = false,
    required this.people,
    required this.error,
    required this.onAsk,
    required this.onOpen,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.of(context).disableAnimations;
    final Widget inner;
    if (short) {
      inner = Padding(
        key: const ValueKey('short'),
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 6),
        child: Text(
          l10n.findNameShort,
          style: HaloType.sans(size: 13, color: HaloColors.text),
        ),
      );
    } else if (!asked && auto) {
      inner = const Padding(
        key: ValueKey('busy'),
        padding: EdgeInsets.fromLTRB(20, 10, 20, 10),
        child: HaloBar(value: null, height: 3),
      );
    } else if (!asked) {
      inner = PressScale(
        key: const ValueKey('ask'),
        scale: 0.98,
        label: l10n.searchPeopleAsk(query),
        onTap: onAsk,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 14),
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
          decoration: BoxDecoration(
            color: HaloColors.surface2,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: HaloColors.line, width: 0.5),
          ),
          child: Row(
            children: [
              StrokeIcon(
                const [
                  'M12 12a4 4 0 1 0 0-8a4 4 0 1 0 0 8z',
                  'M4 20c1.5-3.5 4.5-5 8-5s6.5 1.5 8 5',
                ],
                size: 18,
                color: HaloColors.amber,
                stroke: 1.6,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  l10n.searchPeopleAsk(query),
                  semanticsLabel: '',
                  style: HaloType.sans(size: 13.5, color: HaloColors.text),
                ),
              ),
              StrokeIcon(
                const ['M9 5l7 7l-7 7'],
                size: 16,
                color: HaloColors.text2,
                pointing: true,
              ),
            ],
          ),
        ),
      );
    } else if (torDown && (busy || error != PeopleError.none)) {
      inner = Semantics(
        key: const ValueKey('needs-tor'),
        button: true,
        child: NoticeBanner(
          glyph: NoticeGlyph.link,
          text: l10n.handleSearchNeedsTor,
          color: HaloColors.warn,
          textColor: HaloColors.warnText,
          onTap: onAdd,
          margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
        ),
      );
    } else if (busy) {
      inner = Padding(
        key: ValueKey(slow ? 'slow' : 'busy'),
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const HaloBar(value: null, height: 3),
            if (slow) ...[
              const SizedBox(height: 10),
              Text(
                l10n.handleStillReaching,
                style: HaloType.sans(size: 13, color: HaloColors.text),
              ),
            ],
          ],
        ),
      );
    } else if (error != PeopleError.none || people.isEmpty) {
      inner = Padding(
        key: ValueKey('msg$error'),
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 6),
        child: Text(switch (error) {
          PeopleError.offline => l10n.searchPeopleOffline,
          PeopleError.busy => l10n.searchPeopleBusy,
          PeopleError.unreachable => l10n.searchPeopleUnreachable,
          PeopleError.none => l10n.searchPeopleNone,
        }, style: HaloType.sans(size: 13, color: HaloColors.text)),
      );
    } else {
      inner = Column(
        key: ValueKey('people${people.length}'),
        children: [
          for (final p in people) _PersonRow(p: p, onTap: () => onOpen(p)),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Label(l10n.searchPeople),
        EaseSize(
          duration: const Duration(milliseconds: 240),
          child: AnimatedSwitcher(
            duration: Duration(milliseconds: still ? 0 : 200),
            child: inner,
          ),
        ),
        // find by @name says tor only where it is tor: fast asks straight
        if (!findNameNew || appState.sendMode == 'private')
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
            child: Text(
              l10n.searchPeopleLine,
              style: HaloType.mono(size: 9.5, color: HaloColors.text),
            ),
          ),
      ],
    );
  }
}

// the round seal the public page shows, its letter the handle's first
class PersonSeal extends StatelessWidget {
  final String handle;
  final double size;
  const PersonSeal({super.key, required this.handle, required this.size});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF8BC5C), Color(0xFF6E2F07)],
        ),
      ),
      child: Text(
        handle.isEmpty ? '·' : handle[0].toUpperCase(),
        style: HaloType.serif(
          size: size * 0.44,
          color: const Color(0xFF2A1400),
          height: 1,
        ),
      ),
    );
  }
}

class PersonTick extends StatelessWidget {
  final double size;
  const PersonTick({super.key, this.size = 14});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: HaloColors.green,
      ),
      child: StrokeIcon(
        const ['M6 12.5l4 4l8-9'],
        size: size * 0.72,
        color: HaloColors.ink,
        stroke: 2.6,
      ),
    );
  }
}

class _PersonRow extends StatelessWidget {
  final PublicHandle p;
  final VoidCallback onTap;
  const _PersonRow({required this.p, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return PressScale(
      scale: 0.98,
      haptic: false,
      label: '@${p.handle}${p.name.isEmpty ? '' : ', ${p.name}'}',
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: Row(
          children: [
            PersonSeal(handle: p.handle, size: 42),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          ltr('@${p.handle}'),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: HaloType.sans(
                            size: 15,
                            weight: FontWeight.w600,
                            color: HaloColors.text,
                          ),
                        ),
                      ),
                      if (p.verified) ...[
                        const SizedBox(width: 6),
                        const PersonTick(),
                      ],
                    ],
                  ),
                  if (p.name.isNotEmpty)
                    Text(
                      p.name,
                      textDirection: writtenDir(p.name),
                      textAlign: startOf(context),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: HaloType.sans(size: 13, color: HaloColors.text),
                    ),
                  if (p.bio.isNotEmpty)
                    Text(
                      p.bio,
                      textDirection: writtenDir(p.bio),
                      textAlign: startOf(context),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: HaloType.sans(size: 12, color: HaloColors.text),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// a public profile: who they say they are, the key to compare, and add
class _PersonSheet extends StatefulWidget {
  final PublicHandle p;
  const _PersonSheet({required this.p});
  @override
  State<_PersonSheet> createState() => _PersonSheetState();
}

class _PersonSheetState extends State<_PersonSheet>
    with SingleTickerProviderStateMixin {
  bool _adding = false;
  // why the last add went nowhere, said under the button; the sheet stays
  String? _why;
  late final _shake = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 380),
  );

  @override
  void dispose() {
    _shake.dispose();
    super.dispose();
  }

  Future<void> _add() async {
    if (_adding) return;
    HapticFeedback.lightImpact();
    setState(() {
      _adding = true;
      _why = null;
    });
    final (line, added) = await handleHaloUriAdded('@${widget.p.handle}');
    if (!mounted) return;
    if (added) {
      Navigator.of(context).pop();
      showHaloToast(context, line);
      return;
    }
    HapticFeedback.heavyImpact();
    setState(() {
      _adding = false;
      _why = line;
    });
    if (!MediaQuery.of(context).disableAnimations) _shake.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.p;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 0, 22, 18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SheetHandle(),
            const SizedBox(height: 14),
            PersonSeal(handle: p.handle, size: 68),
            const SizedBox(height: 14),
            Text(
              ltr('@${p.handle}'),
              style: HaloType.serif(size: 24, color: HaloColors.text),
            ),
            if (p.verified) ...[
              const SizedBox(height: 6),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const PersonTick(size: 13),
                  const SizedBox(width: 6),
                  Text(
                    l10n.peopleVerified,
                    style: HaloType.mono(
                      size: 10.5,
                      color: HaloColors.greenText,
                      letter: 0.4,
                    ),
                  ),
                ],
              ),
            ],
            if (p.name.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(
                p.name,
                textDirection: writtenDir(p.name),
                textAlign: TextAlign.center,
                style: HaloType.sans(
                  size: 15,
                  weight: FontWeight.w600,
                  color: HaloColors.text,
                ),
              ),
            ],
            if (p.bio.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                p.bio,
                textDirection: writtenDir(p.bio),
                textAlign: TextAlign.center,
                style: HaloType.sans(
                  size: 13.5,
                  color: HaloColors.text,
                  height: 1.45,
                ),
              ),
            ],
            if (p.fp.isNotEmpty) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: HaloColors.surface3,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    Text(
                      // one piece, so arabic and persian never break it
                      l10n.peopleFingerprint(p.fp.replaceAll(' ', '\u00a0')),
                      style: HaloType.mono(size: 11, color: HaloColors.text),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      l10n.peopleFingerprintLine,
                      textAlign: TextAlign.center,
                      style: HaloType.sans(size: 11.5, color: HaloColors.text),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 18),
            AnimatedBuilder(
              animation: _shake,
              // a damped side to side, three swings, when the add went nowhere
              builder: (_, child) => Transform.translate(
                offset: Offset(
                  math.sin(_shake.value * math.pi * 6) * 9 * (1 - _shake.value),
                  0,
                ),
                child: child,
              ),
              child: PressScale(
                onTap: _adding ? null : _add,
                label: _adding ? l10n.peopleAdding : l10n.peopleAdd,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  height: 48,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: _adding ? HaloColors.amberSoft : HaloColors.amber,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: RiseSwap(
                    alignment: Alignment.center,
                    child: Text(
                      _adding ? l10n.peopleAdding : l10n.peopleAdd,
                      key: ValueKey(_adding),
                      style: HaloType.sans(
                        size: 15,
                        weight: FontWeight.w600,
                        color: _adding
                            ? HaloColors.amberText
                            : HaloColors.onAmber,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            EaseSize(
              duration: const Duration(milliseconds: 220),
              child: _adding
                  ? const Padding(
                      padding: EdgeInsets.fromLTRB(40, 12, 40, 0),
                      child: HaloBar(value: null, height: 3),
                    )
                  : _why == null
                  ? const SizedBox(width: double.infinity)
                  : Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Semantics(
                        liveRegion: true,
                        child: Text(
                          _why!,
                          textAlign: TextAlign.center,
                          style: HaloType.sans(
                            size: 13,
                            weight: FontWeight.w500,
                            color: HaloColors.roseText,
                          ),
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _face(
  String? groupId,
  String? peer,
  int? avatar,
  String name,
  double s,
) {
  if (groupId != null) {
    return GroupFace(
      groupId: groupId,
      size: s,
      radius: s * 0.3,
      child: Container(
        width: s,
        height: s,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: HaloColors.amberSoft,
          borderRadius: BorderRadius.circular(s * 0.3),
          border: Border.all(color: HaloColors.amber.withValues(alpha: 0.35)),
        ),
        child: Text(
          name.isEmpty ? '·' : name.characters.first.toUpperCase(),
          style: HaloType.serif(
            size: s * 0.45,
            italic: true,
            color: HaloColors.amberText,
            height: 1,
          ),
        ),
      ),
    );
  }
  if (peer != null && isDevChat(peer)) return DevAvatar(size: s, tick: s >= 36);
  return KryfoAvatar(seed: peer ?? '', size: s, choice: avatar);
}

class _NameRow extends StatelessWidget {
  final _Name n;
  final String query;
  final VoidCallback onTap;
  const _NameRow({required this.n, required this.query, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return PressScale(
      scale: 0.98,
      haptic: false,
      label: n.name,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: Row(
          children: [
            _face(n.groupId, n.peer, n.avatar, n.name, 40),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Lit(
                    text: n.name,
                    query: query,
                    style: HaloType.sans(
                      size: 15,
                      weight: FontWeight.w600,
                      color: HaloColors.text,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    n.sub,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: HaloType.mono(size: 10.5, color: HaloColors.text),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChatBlock extends StatefulWidget {
  final _Chat chat;
  final String query;
  final SearchKind kind;
  final Future<void> Function({String? groupId, String? peer, String? uid})
  onOpen;
  const _ChatBlock({
    super.key,
    required this.chat,
    required this.query,
    required this.kind,
    required this.onOpen,
  });
  @override
  State<_ChatBlock> createState() => _ChatBlockState();
}

class _ChatBlockState extends State<_ChatBlock> {
  bool _all = false;

  @override
  Widget build(BuildContext context) {
    final c = widget.chat;
    final photos = widget.kind == SearchKind.photos;
    final cap = photos ? 9 : 3;
    final shown = _all ? c.hits : c.hits.take(cap).toList();
    final rest = c.hits.length - shown.length;
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
      child: Container(
        decoration: BoxDecoration(
          color: HaloColors.surface2,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: HaloColors.line, width: 0.5),
        ),
        clipBehavior: Clip.antiAlias,
        child: EaseSize(
          duration: const Duration(milliseconds: 240),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              PressScale(
                scale: 0.99,
                haptic: false,
                label: c.name,
                onTap: () => widget.onOpen(groupId: c.groupId, peer: c.peer),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 10, 12, 6),
                  child: Row(
                    children: [
                      _face(c.groupId, c.peer, c.avatar, c.name, 28),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          c.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: HaloType.sans(
                            size: 14,
                            weight: FontWeight.w600,
                            color: HaloColors.text,
                          ),
                        ),
                      ),
                      if (c.kept == 0) ...[
                        const SizedBox(width: 8),
                        Text(
                          l10n.searchMatches(c.hits.length),
                          style: HaloType.mono(
                            size: 10,
                            color: HaloColors.amberText,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              // one plain line: how many, and where to read them
              if (c.kept > 0)
                PressScale(
                  scale: 0.99,
                  haptic: false,
                  onTap: () => widget.onOpen(groupId: c.groupId, peer: c.peer),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 2, 12, 12),
                    child: Text(
                      l10n.searchKeptMatches(c.kept),
                      style: HaloType.sans(size: 13, color: HaloColors.text),
                    ),
                  ),
                )
              else if (photos)
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 2, 8, 8),
                  child: LayoutBuilder(
                    builder: (_, box) {
                      // three to a row; a computer's wide one keeps them
                      // a thumbnail's size
                      final n = onDesktop
                          ? math.max(
                              3,
                              ((box.maxWidth + 4) / (kDeskTile + 4)).ceil(),
                            )
                          : 3;
                      final w = (box.maxWidth - 4 * (n - 1)) / n;
                      return Wrap(
                        spacing: 4,
                        runSpacing: 4,
                        children: [
                          for (final h in shown)
                            if (h.mediaPath != null)
                              _Thumb(
                                path: h.mediaPath!,
                                size: w,
                                label: mediaTileLabel(
                                  h.when,
                                  from: h.out ? null : h.sender,
                                  video: h.video,
                                ),
                                onTap: () => widget.onOpen(
                                  groupId: c.groupId,
                                  peer: c.peer,
                                  uid: h.uid,
                                ),
                              ),
                        ],
                      );
                    },
                  ),
                )
              else
                for (final h in shown)
                  _HitRow(
                    hit: h,
                    query: widget.query,
                    group: c.groupId != null,
                    onTap: () => widget.onOpen(
                      groupId: c.groupId,
                      peer: c.peer,
                      uid: h.uid,
                    ),
                  ),
              if (rest > 0)
                PressScale(
                  haptic: false,
                  label: l10n.searchMore(rest),
                  onTap: () {
                    HapticFeedback.selectionClick();
                    setState(() => _all = true);
                  },
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
                    child: Text(
                      l10n.searchMore(rest),
                      semanticsLabel: '',
                      style: HaloType.sans(
                        size: 12.5,
                        weight: FontWeight.w600,
                        color: HaloColors.amberText,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HitRow extends StatelessWidget {
  final _Hit hit;
  final String query;
  final bool group;
  final VoidCallback onTap;
  const _HitRow({
    required this.hit,
    required this.query,
    required this.group,
    required this.onTap,
  });

  List<String>? get _glyph {
    if (hit.poll) return pollGlyph;
    if (hit.video) return const ['M5 6h10v12H5z', 'M15 10l4-2v8l-4-2'];
    if (hit.fileName != null) {
      return const ['M7 3h7l4 4v14H7z', 'M14 3v4h4'];
    }
    if (hit.mediaPath != null) {
      return const ['M4 6h16v12H4z', 'M4 15l5-4l4 3l3-2l4 3'];
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final sameDay =
        now.year == hit.when.year &&
        now.month == hit.when.month &&
        now.day == hit.when.day;
    final when = sameDay ? hourMinute(hit.when) : dayMonthMaybeYear(hit.when);
    final text = hit.text.isNotEmpty ? hit.text : (hit.fileName ?? '');
    final glyph = _glyph;
    return PressScale(
      scale: 0.99,
      haptic: false,
      label: '${hit.sender}, $when, $text',
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: HaloColors.line, width: 0.5)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (hit.mediaPath != null && !hit.poll) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SizedBox(
                  width: 40,
                  height: 40,
                  // its blur, then the photo fading up once decoded
                  child: SealedPicture(
                    path: hit.mediaPath!,
                    image: mediaImage(hit.mediaPath!, decodePx(context, 40)),
                    errorBuilder: (_, _, _) =>
                        const SizedBox(width: 40, height: 40),
                  ),
                ),
              ),
              const SizedBox(width: 10),
            ] else if (glyph != null) ...[
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: StrokeIcon(
                  glyph,
                  size: 16,
                  color: HaloColors.amber,
                  stroke: 1.6,
                ),
              ),
              const SizedBox(width: 8),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      if (group)
                        Flexible(
                          child: Text(
                            hit.sender,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: HaloType.mono(
                              size: 10,
                              color: hit.out
                                  ? HaloColors.amberText
                                  : HaloColors.text,
                            ),
                          ),
                        )
                      else
                        const Spacer(),
                      if (group) const Spacer(),
                      Text(
                        when,
                        style: HaloType.mono(size: 10, color: HaloColors.text),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  _Lit(
                    text: text,
                    query: query,
                    snip: true,
                    maxLines: 3,
                    style: HaloType.sans(
                      size: 13.5,
                      color: HaloColors.text,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// text with what matched lit in amber
class _Lit extends StatelessWidget {
  final String text;
  final String query;
  final TextStyle style;
  final bool snip;
  final int maxLines;
  const _Lit({
    required this.text,
    required this.query,
    required this.style,
    this.snip = false,
    this.maxLines = 1,
  });
  @override
  Widget build(BuildContext context) {
    var t = text;
    var ranges = matchRanges(text, query);
    if (snip) {
      final s = snippet(text, ranges);
      t = s.text;
      ranges = s.ranges;
    }
    final spans = <TextSpan>[];
    var at = 0;
    final lit = style.copyWith(
      color: HaloColors.amberText,
      fontWeight: FontWeight.w700,
    );
    for (final r in ranges) {
      if (r.$1 < at || r.$2 > t.length) continue;
      if (r.$1 > at) spans.add(TextSpan(text: t.substring(at, r.$1)));
      spans.add(TextSpan(text: t.substring(r.$1, r.$2), style: lit));
      at = r.$2;
    }
    if (at < t.length) spans.add(TextSpan(text: t.substring(at)));
    return Text.rich(
      TextSpan(style: style, children: spans),
      textDirection: writtenDir(t),
      textAlign: startOf(context),
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
    );
  }
}

class _Thumb extends StatelessWidget {
  final String path;
  final double size;
  final VoidCallback onTap;
  final String label;
  const _Thumb({
    required this.path,
    required this.size,
    required this.onTap,
    required this.label,
  });
  @override
  Widget build(BuildContext context) {
    return PressScale(
      scale: 0.96,
      haptic: false,
      label: label,
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: SizedBox(
          width: size,
          height: size,
          child: SealedPicture(
            path: path,
            image: mediaImage(path, decodePx(context, size)),
            errorBuilder: (_, _, _) => Container(
              width: size,
              height: size,
              color: HaloColors.surface3,
            ),
          ),
        ),
      ),
    );
  }
}

/// opens search: the field grows out of home's search button while the page
/// fades in around it, and shrinks back into it on the way out. with less
/// movement only a short fade of the whole page
Route<void> searchRoute(BuildContext context) {
  final still = motionStill(context);
  return PageRouteBuilder<void>(
    transitionDuration: still ? kSearchFade : kSearchOpen,
    reverseTransitionDuration: still ? kSearchFade : kSearchClose,
    pageBuilder: (_, _, _) => const SearchScreen(),
    transitionsBuilder: (_, a, _, child) => FadeTransition(
      opacity: still
          ? a
          // the page's ground covers home early and uncovers it late; what
          // is on it fades on its own (_SearchScreenState._around)
          : CurvedAnimation(
              parent: a,
              curve: const Interval(0, 0.45, curve: Curves.easeOut),
              reverseCurve: const Interval(0, 0.45, curve: Curves.easeIn),
            ),
      child: child,
    ),
  );
}

const kSearchOpen = Duration(milliseconds: 300);
const kSearchClose = Duration(milliseconds: 260);
const kSearchFade = Duration(milliseconds: 150);

// how many rows a whole number reads as
String searchCount(int n) => whole(n);
