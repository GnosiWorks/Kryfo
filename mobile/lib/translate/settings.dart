// SPDX-License-Identifier: GPL-3.0-or-later
// translation's settings and each chat's auto-translate switch. they say
// which languages a person reads, so they are kept in the identity's
// encrypted database, never in plain preferences.
import 'dart:convert';

import 'package:crypto/crypto.dart' show sha256;
import 'package:sqflite_sqlcipher/sqflite.dart';

import '../twin_triggers.dart';
import 'catalog.dart' show LangBundle;

class TranslateSettings {
  // translation offered at all
  final bool on;
  // languages the person reads, as tags of kLanguageNames. the app's own
  // counts only when ticked here
  final List<String> mine;
  // what to translate into: '' for the app's language
  final String target;
  // a chat nobody set translates on its own
  final bool autoDefault;
  // model downloads wait for wi-fi
  final bool wifiOnly;
  // languages never offered, until the person takes one off the list
  final List<String> never;
  // times translation was turned off: each container drops its kept
  // translations once for each
  final int offs;
  // times a pack was removed, by what it takes ("from:de", "to:de"): each
  // container drops the kept translations those made, once for each
  final Map<String, int> cuts;
  // the app's language was ticked once for settings kept when it counted
  // as read by itself (up to 0.6.3). false only as read from before
  final bool appTicked;

  const TranslateSettings({
    this.on = true,
    this.mine = const [],
    this.target = '',
    this.autoDefault = false,
    this.wifiOnly = true,
    this.never = const [],
    this.offs = 0,
    this.cuts = const {},
    this.appTicked = true,
  });

  TranslateSettings copyWith({
    bool? on,
    List<String>? mine,
    String? target,
    bool? autoDefault,
    bool? wifiOnly,
    List<String>? never,
    int? offs,
    Map<String, int>? cuts,
    bool? appTicked,
  }) => TranslateSettings(
    on: on ?? this.on,
    mine: mine ?? this.mine,
    target: target ?? this.target,
    autoDefault: autoDefault ?? this.autoDefault,
    wifiOnly: wifiOnly ?? this.wifiOnly,
    never: never ?? this.never,
    offs: offs ?? this.offs,
    cuts: cuts ?? this.cuts,
    appTicked: appTicked ?? this.appTicked,
  );

  Map<String, Object?> toJson() => {
    'on': on,
    'mine': mine,
    'target': target,
    'auto': autoDefault,
    'wifi': wifiOnly,
    'never': never,
    'offs': offs,
    'cuts': cuts,
    'app': appTicked,
  };

  static TranslateSettings fromJson(String? s) {
    // nothing kept: from before as well, when the app's language was read
    if (s == null) return const TranslateSettings(appTicked: false);
    try {
      final j = jsonDecode(s) as Map<String, dynamic>;
      return TranslateSettings(
        on: j['on'] as bool? ?? true,
        mine: [for (final l in (j['mine'] as List? ?? const [])) l as String],
        target: j['target'] as String? ?? '',
        autoDefault: j['auto'] as bool? ?? false,
        wifiOnly: j['wifi'] as bool? ?? true,
        never: [for (final l in (j['never'] as List? ?? const [])) l as String],
        offs: (j['offs'] as num?)?.toInt() ?? 0,
        cuts: {
          for (final e
              in (j['cuts'] as Map<String, dynamic>? ?? const {}).entries)
            if (e.value is num) e.key: (e.value as num).toInt(),
        },
        appTicked: j['app'] as bool? ?? false,
      );
    } catch (_) {
      return const TranslateSettings();
    }
  }
}

// a message's translation kept beside it: made from the words with this
// hash, in this direction
class KeptTranslation {
  final String src;
  final String way;
  final String text;
  const KeptTranslation(this.src, this.way, this.text);

  static String hashOf(String words) =>
      sha256.convert(utf8.encode(words)).toString();
}

abstract class TranslateStore {
  Future<TranslateSettings> load();
  Future<void> save(TranslateSettings s);
  // null when the chat was never set: the default applies
  Future<bool?> chatAuto(String chatId);
  Future<void> setChatAuto(String chatId, bool? on);
  // the person put the chat's translate bar away
  Future<bool> barHidden(String chatId);
  Future<void> setBarHidden(String chatId, bool hidden);
  // the chat's kept translations by message uid
  Future<Map<String, KeptTranslation>> kept(String chatId);
  // [words] are only checked against the message, never stored
  Future<void> keep(String chatId, String uid, KeptTranslation t, String words);
  Future<void> unkeep(String chatId, String uid);
  // every kept translation in the open containers goes, once per [offs];
  // and the ones each of [cuts] takes, once per its count
  Future<void> dropKept(int offs, {Map<String, int> cuts = const {}});
}

class MemoryTranslateStore implements TranslateStore {
  TranslateSettings settings;
  final Map<String, bool> chats = {};
  MemoryTranslateStore([this.settings = const TranslateSettings()]);

  @override
  Future<TranslateSettings> load() async => settings;
  @override
  Future<void> save(TranslateSettings s) async => settings = s;
  @override
  Future<bool?> chatAuto(String chatId) async => chats[chatId];
  @override
  Future<void> setChatAuto(String chatId, bool? on) async =>
      on == null ? chats.remove(chatId) : chats[chatId] = on;
  final Set<String> barsHidden = {};
  @override
  Future<bool> barHidden(String chatId) async => barsHidden.contains(chatId);
  @override
  Future<void> setBarHidden(String chatId, bool hidden) async =>
      hidden ? barsHidden.add(chatId) : barsHidden.remove(chatId);
  final Map<String, Map<String, KeptTranslation>> keptRows = {};
  @override
  Future<Map<String, KeptTranslation>> kept(String chatId) async => {
    ...?keptRows[chatId],
  };
  @override
  Future<void> keep(
    String chatId,
    String uid,
    KeptTranslation t,
    String words,
  ) async => (keptRows[chatId] ??= {})[uid] = t;
  @override
  Future<void> unkeep(String chatId, String uid) async =>
      keptRows[chatId]?.remove(uid);
  int dropped = 0;
  final Map<String, int> cutDone = {};
  @override
  Future<void> dropKept(int offs, {Map<String, int> cuts = const {}}) async {
    if (offs > dropped) {
      dropped = offs;
      keptRows.clear();
    }
    for (final e in cuts.entries) {
      if ((cutDone[e.key] ?? 0) >= e.value) continue;
      cutDone[e.key] = e.value;
      for (final rows in keptRows.values) {
        rows.removeWhere((_, t) => cutTakes(e.key, t.way));
      }
    }
  }
}

// two small tables, made when first used. a chat's rows go with its
// contact or its group, a kept translation with its message or its words
class DbTranslateStore implements TranslateStore {
  // the identity's database, and the one a chat lives in (a hidden chat's
  // is the vault's)
  final Future<Database> Function() db;
  final Future<Database> Function(String chatId) chatDb;
  // every container open now: the primary, and the vault while it is open
  final Future<List<Database>> Function() open;
  DbTranslateStore(
    this.db, {
    Future<Database> Function(String)? chatDb,
    Future<List<Database>> Function()? open,
  }) : chatDb = chatDb ?? ((_) => db()),
       open = open ?? (() async => [await db()]);

  // the setup, once per open database
  static final _made = Expando<Future<void>>();

  static Future<Database> _ready(Database d) async {
    final f = _made[d] ??= _make(d);
    try {
      await f;
    } catch (_) {
      _made[d] = null;
      rethrow;
    }
    return d;
  }

  // the tables and their triggers in one go: a table without its triggers
  // would outlive what it belongs to
  static Future<void> _make(Database d) async {
    final b = d.batch()
      ..execute('''
        CREATE TABLE IF NOT EXISTS translate_prefs (
          k TEXT PRIMARY KEY,
          v TEXT NOT NULL
        )
      ''')
      ..execute(
        'CREATE TRIGGER IF NOT EXISTS translate_prefs_follow AFTER DELETE ON '
        "contacts BEGIN DELETE FROM translate_prefs WHERE k IN ('chat:' || "
        "old.halo_id, 'bar:' || old.halo_id); END",
      )
      ..execute('''
        CREATE TABLE IF NOT EXISTS translate_kept (
          uid TEXT PRIMARY KEY,
          chat TEXT NOT NULL,
          src TEXT NOT NULL,
          way TEXT NOT NULL,
          body TEXT NOT NULL
        )
      ''')
      ..execute(
        'CREATE INDEX IF NOT EXISTS translate_kept_chat ON '
        'translate_kept(chat)',
      )
      ..execute(kTwinTriggers['translate_kept_gone']!)
      ..execute(
        'CREATE TRIGGER IF NOT EXISTS translate_kept_edited AFTER UPDATE OF '
        'plaintext ON messages WHEN old.plaintext IS NOT new.plaintext BEGIN '
        'DELETE FROM translate_kept WHERE uid = old.msg_uid; END',
      )
      ..execute(
        'CREATE TRIGGER IF NOT EXISTS translate_kept_follow AFTER DELETE ON '
        'contacts BEGIN DELETE FROM translate_kept WHERE chat = old.halo_id; '
        'END',
      );
    // a group's go with its row too: deleted, or moved into or out of the
    // hidden chats
    final groups = await d.query(
      'sqlite_master',
      columns: ['name'],
      where: "type = 'table' AND name = 'groups'",
    );
    if (groups.isNotEmpty) {
      b
        ..execute(
          'CREATE TRIGGER IF NOT EXISTS translate_prefs_group_follow AFTER '
          'DELETE ON groups BEGIN DELETE FROM translate_prefs WHERE k IN '
          "('chat:' || old.group_id, 'bar:' || old.group_id); END",
        )
        ..execute(
          'CREATE TRIGGER IF NOT EXISTS translate_kept_group_follow AFTER '
          'DELETE ON groups BEGIN DELETE FROM translate_kept WHERE chat = '
          'old.group_id; END',
        );
    }
    await b.commit(
      noResult: true,
    ); // a file made before: its trigger takes this chat's alone
    try {
      await twinTriggersAtOpen(d, const ['translate_kept_gone']);
    } catch (_) {
      // the older one goes on until the next open: never the store with it
    }
  }

  static Future<String?> _get(Database d, String k) async {
    final r = await d.query(
      'translate_prefs',
      columns: ['v'],
      where: 'k = ?',
      whereArgs: [k],
    );
    return r.isEmpty ? null : r.first['v'] as String?;
  }

  static Future<void> _put(Database d, String k, String? v) async {
    if (v == null) {
      await d.delete('translate_prefs', where: 'k = ?', whereArgs: [k]);
      return;
    }
    await d.insert('translate_prefs', {
      'k': k,
      'v': v,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  @override
  Future<TranslateSettings> load() async =>
      TranslateSettings.fromJson(await _get(await _ready(await db()), 'all'));

  @override
  Future<void> save(TranslateSettings s) async =>
      _put(await _ready(await db()), 'all', jsonEncode(s.toJson()));

  static String chatKey(String chatId) => 'chat:$chatId';
  static String barKey(String chatId) => 'bar:$chatId';

  @override
  Future<bool?> chatAuto(String chatId) async {
    final v = await _get(await _ready(await chatDb(chatId)), chatKey(chatId));
    return v == null ? null : v == '1';
  }

  @override
  Future<void> setChatAuto(String chatId, bool? on) async => _put(
    await _ready(await chatDb(chatId)),
    chatKey(chatId),
    on == null ? null : (on ? '1' : '0'),
  );

  @override
  Future<bool> barHidden(String chatId) async =>
      await _get(await _ready(await chatDb(chatId)), barKey(chatId)) == '1';

  @override
  Future<void> setBarHidden(String chatId, bool hidden) async => _put(
    await _ready(await chatDb(chatId)),
    barKey(chatId),
    hidden ? '1' : null,
  );

  @override
  Future<Map<String, KeptTranslation>> kept(String chatId) async {
    final d = await _ready(await chatDb(chatId));
    return {
      for (final r in await d.query(
        'translate_kept',
        where: 'chat = ?',
        whereArgs: [chatId],
      ))
        r['uid'] as String: KeptTranslation(
          r['src'] as String,
          r['way'] as String,
          r['body'] as String,
        ),
    };
  }

  // only for a message the chat's database holds with these very words, so
  // its triggers take it and an edit made meanwhile leaves nothing
  @override
  Future<void> keep(
    String chatId,
    String uid,
    KeptTranslation t,
    String words,
  ) async {
    final d = await _ready(await chatDb(chatId));
    await d.rawInsert(
      'INSERT OR REPLACE INTO translate_kept (uid, chat, src, way, body) '
      'SELECT ?, ?, ?, ?, ? WHERE EXISTS (SELECT 1 FROM messages WHERE '
      'msg_uid = ? AND plaintext = ?)',
      [uid, chatId, t.src, t.way, t.text, uid, words],
    );
  }

  @override
  Future<void> unkeep(String chatId, String uid) async {
    final d = await _ready(await chatDb(chatId));
    await d.delete('translate_kept', where: 'uid = ?', whereArgs: [uid]);
  }

  // each container keeps the count it last dropped for, so a vault that
  // was shut catches up when it opens
  @override
  Future<void> dropKept(int offs, {Map<String, int> cuts = const {}}) async {
    for (final d in await open()) {
      await _ready(d);
      await d.transaction((t) async {
        Future<int> had(String k) async {
          final r = await t.query(
            'translate_prefs',
            columns: ['v'],
            where: 'k = ?',
            whereArgs: [k],
          );
          return r.isEmpty ? 0 : int.tryParse('${r.first['v']}') ?? 0;
        }

        Future<void> mark(String k, int n) => t.insert('translate_prefs', {
          'k': k,
          'v': '$n',
        }, conflictAlgorithm: ConflictAlgorithm.replace);

        if (offs > 0 && await had('offs') < offs) {
          await t.delete('translate_kept');
          await mark('offs', offs);
        }
        for (final e in cuts.entries) {
          final k = 'cut:${e.key}';
          if (await had(k) >= e.value) continue;
          final glob = _cutGlob(e.key);
          if (glob != null) {
            await t.delete(
              'translate_kept',
              where: 'way GLOB ?',
              whereArgs: [glob],
            );
          }
          await mark(k, e.value);
        }
      });
    }
  }

  // the ways a cut takes, as a glob over "from>to>hant"; language tags
  // hold no glob signs, anything else takes nothing
  static String? _cutGlob(String key) {
    final ok = RegExp(r'^(from|to):[A-Za-z_]+$');
    if (!ok.hasMatch(key)) return null;
    final lang = key.substring(key.indexOf(':') + 1);
    return key.startsWith('from:') ? '$lang>*' : '*>$lang>*';
  }
}

// a chat deleted with its contact row kept: its switch, its bar and its
// kept translations go. no table yet means nothing was ever set
Future<void> forgetChatTranslate(
  Future<Database> Function() db,
  String chatId,
) async {
  try {
    await (await db()).delete(
      'translate_kept',
      where: 'chat = ?',
      whereArgs: [chatId],
    );
  } catch (_) {}
  try {
    await (await db()).delete(
      'translate_prefs',
      where: 'k IN (?, ?)',
      whereArgs: [
        DbTranslateStore.chatKey(chatId),
        DbTranslateStore.barKey(chatId),
      ],
    );
  } catch (_) {}
}

// what removing [packs] takes from the kept translations: the ones from a
// language a pack translated out of, and the ones into a language it
// translated into ("from:de", "to:de")
Set<String> cutKeys(Iterable<LangBundle> packs) => {
  for (final b in packs)
    for (final p in b.pairs) ...[
      if (p.split('-').first != 'en') 'from:${p.split('-').first}',
      if (p.split('-').last != 'en') 'to:${p.split('-').last}',
    ],
};

// whether a kept translation's way ("de>en>none") is one [key] takes
bool cutTakes(String key, String way) {
  final parts = way.split('>');
  if (parts.length < 2) return false;
  if (key.startsWith('from:')) return parts[0] == key.substring(5);
  if (key.startsWith('to:')) return parts[1] == key.substring(3);
  return false;
}
