// SPDX-License-Identifier: GPL-3.0-or-later
// pick a name and members, then create and announce the group

import '../desktop/desktop_mode.dart' show onDesktop;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../devices/own_ask.dart' show kAskNewGroup;
import '../main.dart'
    show
        appState,
        linkedRole,
        groupsHere,
        GroupFull,
        AppStateAsks,
        AppStateGroups;
import '../widgets/confirm_sheet.dart';
import 'home_screen.dart' show ContactPreview;
import '../theme.dart';
import '../widgets/breathing_ring.dart';
import '../widgets/pick_row.dart';
import 'group_chat_screen.dart';
import '../widgets/motion.dart' show haloRoute;
import '../widgets/stagger_in.dart';
import '../l10n/l10n.dart';
import '../widgets/shift_tap_guard.dart';
import '../wide/wide_pane.dart';

// a group is made with contacts: someone not blocked to pick
bool canMakeGroupWith(Iterable<ContactPreview> contacts) =>
    contacts.any((c) => !c.blocked);

// + New on home. with nobody to pick, a sheet says why and offers to add
// someone instead; nothing is made on the way
Future<void> openNewGroup(
  BuildContext context, {
  required Future<void> Function() onAdd,
}) async {
  // a linked device's phone makes its groups; an older phone does not, and
  // one line says so
  if (!groupsHere) {
    showHaloToast(context, l10n.linkedGroupOnPhone);
    return;
  }
  if (canMakeGroupWith(appState.contacts)) {
    await deskPush(context, haloRoute(const NewGroupScreen()));
    return;
  }
  HapticFeedback.selectionClick();
  final add = await showConfirmSheet(
    context,
    title: l10n.newGroupNeedsContacts,
    line: l10n.newGroupAddSomeoneFirst,
    yes: l10n.homeAddSomeone,
    keep: l10n.homeNotNow,
    rose: false,
  );
  if (add && context.mounted) await onAdd();
}

class NewGroupScreen extends StatefulWidget {
  const NewGroupScreen({super.key});
  @override
  State<NewGroupScreen> createState() => _NewGroupScreenState();
}

class _NewGroupScreenState extends State<NewGroupScreen> {
  final _nameCtrl = TextEditingController();
  final Set<String> _selected = {};
  bool _creating = false;

  bool get _canCreate =>
      _nameCtrl.text.trim().isNotEmpty && _selected.isNotEmpty && !_creating;

  Future<void> _create() async {
    setState(() => _creating = true);
    // on a linked device the phone makes it: the group comes back as all do
    if (linkedRole) {
      final line = await appState.askPhoneForGroup(
        kAskNewGroup,
        name: _nameCtrl.text.trim(),
        members: _selected.toList(),
      );
      if (!mounted) return;
      showHaloToast(context, line);
      if (line == l10n.linkedGroupAskSent) {
        Navigator.of(context).pop();
      } else {
        setState(() => _creating = false);
      }
      return;
    }
    final String groupId;
    try {
      groupId = await appState.createGroupAndAnnounce(
        _nameCtrl.text.trim(),
        _selected.toList(),
      );
    } catch (e) {
      // group is full: let the user trim the list
      if (mounted) {
        setState(() => _creating = false);
        showHaloToast(
          context,
          e is GroupFull ? e.message : l10n.newGroupCouldNotCreate,
        );
      }
      return;
    }
    if (!mounted) return;
    // land inside the new group, like other messengers do
    Navigator.of(context).pop();
    Navigator.of(context).push(haloRoute(GroupChatScreen(groupId: groupId)));
  }

  // nobody to pick yet: the same quiet ring the other empty lists use
  Widget _empty() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 44),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: staggerAll([
            BreathingRing(
              size: 98,
              core: 66,
              child: Container(
                width: 66,
                height: 66,
                decoration: BoxDecoration(
                  color: HaloColors.amberSoft,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Icon(
                  Icons.group_add_outlined,
                  color: HaloColors.amber,
                  size: 28,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.newGroupAddAtLeastOne,
              textAlign: TextAlign.center,
              style: HaloType.serif(
                size: 20,
                color: HaloColors.text,
                height: 1.3,
              ),
            ),
          ]),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // someone blocked is never offered
    final contacts = [
      for (final c in appState.contacts)
        if (!c.blocked) c,
    ];
    return Scaffold(
      backgroundColor: HaloColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(4, 6, 12, 6),
              child: Row(
                children: [
                  IconButton(
                    tooltip: l10n.commonBack,
                    icon: Icon(
                      Icons.chevron_left,
                      color: HaloColors.text,
                      size: 26,
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  Expanded(
                    child: Text(
                      l10n.newGroupNewGroup,
                      style: HaloType.pageTitle(),
                    ),
                  ),
                  GestureDetector(
                    onTap: _canCreate ? _create : null,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: _canCreate
                            ? HaloColors.amber
                            : HaloColors.surface3,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        _creating ? l10n.newGroupCreating : l10n.newGroupCreate,
                        style: HaloType.sans(
                          size: 12,
                          weight: FontWeight.w500,
                          color: _canCreate
                              ? HaloColors.onAmber
                              : HaloColors.text3,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: ShiftTapGuard(
                controller: _nameCtrl,
                child: TextField(
                  controller: _nameCtrl,
                  enableIMEPersonalizedLearning: false,
                  onChanged: (_) => setState(() {}),
                  // enter makes the group on a computer, once it can be
                  onSubmitted: onDesktop
                      ? (_) {
                          if (_canCreate) _create();
                        }
                      : null,
                  style: HaloType.sans(size: 16, color: HaloColors.text),
                  cursorColor: HaloColors.amber,
                  decoration: InputDecoration(
                    hintText: l10n.newGroupGroupName,
                    hintStyle: HaloType.serif(
                      size: 16,
                      italic: true,
                      color: HaloColors.text2,
                    ),
                    filled: true,
                    fillColor: HaloColors.surface2,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 14,
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 6),
              child: Row(
                children: [
                  Text(
                    l10n.newGroupMembers,
                    style: HaloType.mono(
                      size: 10,
                      color: HaloColors.text,
                      letter: 0.14,
                    ),
                  ),
                  const SizedBox(width: 12),
                  // the count gives way at large text rather than running off
                  Expanded(
                    child: Text(
                      _selected.isEmpty
                          ? l10n.newGroupPickAtLeastOne
                          : l10n.newGroupSelected(_selected.length),
                      textAlign: TextAlign.end,
                      style: HaloType.mono(
                        size: 10,
                        color: HaloColors.text,
                        letter: 0.14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: contacts.isEmpty
                  ? _empty()
                  : ListView.builder(
                      itemCount: contacts.length,
                      itemBuilder: (_, i) {
                        final c = contacts[i];
                        final picked = _selected.contains(c.haloId);
                        return StaggerIn(
                          index: i,
                          child: PickRow(
                            id: c.haloId,
                            nickname: c.nickname,
                            seed: c.avatarSeed,
                            face: c.avatar,
                            picked: picked,
                            onTap: () => setState(() {
                              if (picked) {
                                _selected.remove(c.haloId);
                              } else {
                                _selected.add(c.haloId);
                              }
                            }),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
