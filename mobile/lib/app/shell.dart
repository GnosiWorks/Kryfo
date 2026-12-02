// SPDX-License-Identifier: GPL-3.0-or-later
// the root shell and the add sheet

part of '../main.dart';

class RootShell extends StatefulWidget {
  const RootShell({super.key});
  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  // under a pushed page it waits for a still moment (covered_rebuild.dart)
  late final _later = CoveredRebuild(
    covered: () => mounted && Navigator.maybeOf(context)?.canPop() == true,
    rebuild: () {
      if (mounted) setState(() {});
    },
  );

  @override
  void initState() {
    super.initState();
    appState.addListener(_onChange);
    // boot after the first frame is on screen. loading libhalo.so pulls in the
    // whole go runtime + embedded tor and blocks briefly, and before the first
    // paint that can trip the anr watchdog on weak phones.
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => appState.bootWhenWanted(),
    );
  }

  void _onChange() => _later.changed();

  @override
  void dispose() {
    _later.dispose();
    appState.removeListener(_onChange);
    super.dispose();
  }

  void _open(Widget w) {
    deskPush(context, haloRoute(w));
  }

  @override
  Widget build(BuildContext context) {
    if (!appState.ready) {
      return Scaffold(
        backgroundColor: HaloColors.surface,
        body: Center(
          child: Text(
            appState.onboardingComplete
                ? l10n.appBooting
                : l10n.appSettingUpYourIdentity,
            style: HaloType.mono(size: 11, color: HaloColors.text),
          ),
        ),
      );
    }
    // our names for the people who wrote last in a group, else their @name
    final nicks = <String, String>{
      for (final c in appState.contacts)
        if (c.nickname?.isNotEmpty ?? false)
          c.haloId: c.nickname!
        else if (c.handle != null)
          c.haloId: '@${c.handle}',
    };
    return HomeScreen(
      key: ValueKey(appState.sessionRev),
      // a linked computer shows its phone's name, never its own: until
      // the phone told it, that it is linked
      haloId: linkedRole && ownShownId.isEmpty
          ? l10n.settingsLinkedToYourPhone
          : ownShownId,
      contacts: appState.contacts,
      devRow: appState.devRow,
      pendingCount: appState.pendingCount,
      support: appState.devInbox ? appState.supportWaiting : null,
      groups: appState.groups
          .map(
            (g) => GroupSummary(
              groupId: g.groupId,
              name: g.name,
              memberCount: g.memberCount,
              unread: g.unread,
              mentioned: g.mentioned,
              expiresAt: g.expiresAt,
              joiningAt: g.joiningAt,
              hidden: g.hidden,
              endedBy: g.endedBy,
              preview: groupRowLine(
                body: g.lastBody,
                out: g.lastOut,
                from: g.lastFrom,
                nicks: nicks,
              ),
              when: g.lastAt,
            ),
          )
          .toList(),
      onAddContact: () => showAddContact(context),
      onNewGroup: () =>
          openNewGroup(context, onAdd: () => showAddContact(context)),
      onNewRoom: () async {
        final id = await showRoomCreateSheet(context);
        if (id == null || !mounted) return;
        _open(GroupChatScreen(groupId: id));
      },
      expiredRoomName: appState.expiredRoomName,
      onOpenDev: () => _open(const DevScreen()),
      onOpenSettingsDirect: () => _open(SettingsScreen()),
      onOpenChat: (id) => openChatAt(context, peer: id),
      onOpenGroup: (groupId) async {
        if (!mounted) return;
        deskPush(
          context,
          haloRoute(GroupChatScreen(groupId: groupId)),
          id: 'group:$groupId',
        );
      },
    );
  }
}

Future<void> showAddContact(BuildContext context) async {
  // a linked device adds no one itself: it asks its phone, once the phone
  // said it adds for it. until then its contacts come from the phone alone
  if (!addsHere) {
    showHaloToast(context, l10n.linkedAddOnPhone);
    return;
  }
  final ctrl = TextEditingController();
  if (!onDesktop) warmSharePack();
  final action = await showHaloSheet<String>(
    context,
    builder: (sheetCtx) => _AddSheet(ctrl: ctrl, done: sheetCtx),
  );
  if (action == null || !context.mounted) return;
  if (action == 'mine') {
    await deskPush(context, haloRoute(const MyKryfoScreen()));
    return;
  }
  if (action == 'share') {
    await (onDesktop ? openDeskShare(context) : openShareKryfo(context));
    return;
  }
  if (action == 'find') {
    final line = await showHaloSheet<String>(
      context,
      builder: (_) => const FindNameSheet(),
    );
    if (line == null || !context.mounted) return;
    await appState.refreshContacts();
    if (!context.mounted) return;
    showHaloToast(context, line);
    return;
  }

  String uri;
  if (action == 'scan') {
    appState.warmHelloLane();
    final result = await deskPush<String>(
      context,
      haloRoute<String>(const ScanScreen()),
    );
    if (result == null) return;
    uri = result;
  } else {
    uri = ctrl.text.trim();
    if (uri.isEmpty) return;
  }

  if (!context.mounted) return;
  // a room shows what its link says first: put away, nothing happened
  final status = await takeOwnLink(
    context,
    uri,
    act: action == 'scan' ? addScanned : handleHaloUri,
  );
  if (status == null) return;
  await appState.refreshContacts();
  if (!context.mounted) return;
  showHaloToast(context, status);
}

// the add someone sheet. the field lights up while it is typed in, and
// "add them" fills once there is something to add. the house sheet scrolls
// it above the keyboard
class _AddSheet extends StatefulWidget {
  final TextEditingController ctrl;
  // the sheet's own context, which the choice pops
  final BuildContext done;
  const _AddSheet({required this.ctrl, required this.done});
  @override
  State<_AddSheet> createState() => _AddSheetState();
}

class _AddSheetState extends State<_AddSheet>
    with SingleTickerProviderStateMixin {
  final _focus = FocusNode();
  late final _shake = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 380),
  );

  @override
  void initState() {
    super.initState();
    _focus.addListener(_repaint);
    widget.ctrl.addListener(_repaint);
  }

  void _repaint() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    widget.ctrl.removeListener(_repaint);
    _focus.dispose();
    _shake.dispose();
    super.dispose();
  }

  // nothing to add yet: the sheet stays, the field shakes and takes the
  // focus, so a link can go straight in
  void _add() {
    if (widget.ctrl.text.trim().isNotEmpty) {
      Navigator.pop(widget.done, 'paste');
      return;
    }
    _focus.requestFocus();
    if (!MediaQuery.disableAnimationsOf(context)) _shake.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final sheetCtx = widget.done;
    final still = MediaQuery.disableAnimationsOf(context);
    final d = still ? Duration.zero : const Duration(milliseconds: 200);
    final typed = widget.ctrl.text.trim().isNotEmpty;
    final lit = _focus.hasFocus;
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 0, 22, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SheetHandle(),
            const SizedBox(height: 18),
            Text(
              l10n.appAddSomeone,
              style: HaloType.serif(
                size: 22,
                italic: true,
                color: HaloColors.text,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              l10n.appScanTheirCodeOrShown,
              style: HaloType.sans(size: 12.5, color: HaloColors.text),
            ),
            // on fast an add goes straight, but a room link pasted here
            // goes through tor and waits for it: said before anyone joins
            ListenableBuilder(
              listenable: appState,
              builder: (_, _) => EaseSize(
                child: switch (torWaitLine()) {
                  final wait? => Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      wait,
                      key: const ValueKey('addTorWait'),
                      style: HaloType.sans(
                        size: 12,
                        color: HaloColors.amberText,
                        height: 1.5,
                      ),
                    ),
                  ),
                  null => const SizedBox(width: double.infinity),
                },
              ),
            ),
            // no camera on a computer: the field below is the way in
            if (!onDesktop) ...[
              const SizedBox(height: 16),
              _Pressable(
                onTap: () => Navigator.pop(sheetCtx, 'scan'),
                child: Container(
                  height: 48,
                  decoration: BoxDecoration(
                    color: HaloColors.amber,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.qr_code_scanner,
                        size: 19,
                        color: HaloColors.onAmber,
                      ),
                      const SizedBox(width: 9),
                      Text(
                        l10n.appScanTheirCode,
                        style: HaloType.sans(
                          size: 14,
                          weight: FontWeight.w600,
                          color: HaloColors.onAmber,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
            // find by @name: its own row, the one exact lookup of a name
            _ShareRow(
              key: const ValueKey('findNameRow'),
              icon: Icons.alternate_email_rounded,
              title: l10n.findNameRow,
              hint: l10n.findNameRowLine,
              onTap: () => Navigator.pop(sheetCtx, 'find'),
            ),
            const SizedBox(height: 14),
            AnimatedBuilder(
              animation: _shake,
              // a damped side to side, three swings
              builder: (_, child) => Transform.translate(
                offset: Offset(
                  sin(_shake.value * pi * 6) * 9 * (1 - _shake.value),
                  0,
                ),
                child: child,
              ),
              child: AnimatedContainer(
                duration: d,
                curve: Curves.easeOutCubic,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: HaloColors.surface3,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: lit
                        ? HaloColors.amber.withValues(alpha: 0.7)
                        : HaloColors.line,
                    width: lit ? 1 : 0.5,
                  ),
                ),
                child: ShiftTapGuard(
                  controller: widget.ctrl,
                  child: TextField(
                    textDirection: TextDirection.ltr,
                    controller: widget.ctrl,
                    enableIMEPersonalizedLearning: false,
                    focusNode: _focus,
                    minLines: 1,
                    maxLines: 3,
                    // "add them" under it comes into view with it
                    scrollPadding: const EdgeInsets.fromLTRB(
                      20,
                      20,
                      20,
                      20 + 10 + 46,
                    ),
                    style: HaloType.mono(size: 12, color: HaloColors.text),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: l10n.appAKryfoLinkA,
                      hintStyle: HaloType.mono(
                        size: 12,
                        color: HaloColors.text3,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            _Pressable(
              onTap: _add,
              child: AnimatedContainer(
                duration: d,
                curve: Curves.easeOutCubic,
                height: 46,
                decoration: BoxDecoration(
                  color: typed ? HaloColors.amber : Colors.transparent,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: HaloColors.amber, width: 1),
                ),
                child: Center(
                  child: AnimatedDefaultTextStyle(
                    duration: d,
                    style: HaloType.sans(
                      size: 13.5,
                      weight: FontWeight.w600,
                      color: typed ? HaloColors.onAmber : HaloColors.amberText,
                    ),
                    child: Text(l10n.appAddThem),
                  ),
                ),
              ),
            ),
            // the page with every way in: your own code, a link to send,
            // handles, introductions. a linked device has no code of its
            // own to show: they are its phone's
            if (!linkedRole) const SizedBox(height: 18),
            if (!linkedRole)
              _Pressable(
                onTap: () => Navigator.pop(sheetCtx, 'mine'),
                // the door most people need, so it gets the amber edge and glow
                // the jump button uses
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 15,
                  ),
                  decoration: BoxDecoration(
                    color: HaloColors.surface2,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: HaloColors.amber.withValues(alpha: 0.5),
                      width: 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: HaloColors.amber.withValues(alpha: 0.16),
                        blurRadius: 16,
                        spreadRadius: -2,
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: HaloColors.amberSoft,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        alignment: Alignment.center,
                        child: Icon(
                          Icons.qr_code_2,
                          size: 20,
                          color: HaloColors.amber,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.appEveryWayToAdd,
                              style: HaloType.sans(
                                size: 14.5,
                                weight: FontWeight.w600,
                                color: HaloColors.text,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              l10n.appShowYourCodeSend,
                              style: HaloType.sans(
                                size: 11.5,
                                color: HaloColors.text,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.chevron_right,
                        size: 18,
                        color: HaloColors.amber,
                      ),
                    ],
                  ),
                ),
              ),
            // they have no kryfo yet: give it to them, phone to phone. a
            // plain edge, so the amber door above stays the main one
            if (!linkedRole && !appState.inDecoyView)
              ValueListenableBuilder<bool>(
                valueListenable: shareReady,
                builder: (context, ready, _) => ready || onDesktop
                    ? _ShareRow(
                        hint: onDesktop
                            ? l10n.shareGiveOfflinePc
                            : l10n.shareGiveOffline,
                        onTap: () => Navigator.pop(sheetCtx, 'share'),
                      )
                    : const SizedBox.shrink(),
              ),
            const SizedBox(height: 4),
          ],
        ),
      ),
    );
  }
}

class _ShareRow extends StatelessWidget {
  final VoidCallback onTap;
  final String hint;
  final String? title;
  final IconData icon;
  const _ShareRow({
    super.key,
    required this.onTap,
    required this.hint,
    this.title,
    this.icon = Icons.wifi_rounded,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: _Pressable(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: BoxDecoration(
            color: HaloColors.surface2,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: HaloColors.line, width: 0.5),
          ),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: HaloColors.amberSoft,
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: Icon(icon, size: 20, color: HaloColors.amber),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title ?? l10n.shareNoKryfoYet,
                      style: HaloType.sans(
                        size: 14.5,
                        weight: FontWeight.w600,
                        color: HaloColors.text,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      hint,
                      style: HaloType.sans(size: 11.5, color: HaloColors.text),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, size: 18, color: HaloColors.text3),
            ],
          ),
        ),
      ),
    );
  }
}

class _Pressable extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;
  const _Pressable({required this.child, required this.onTap});
  @override
  State<_Pressable> createState() => _PressableState();
}

class _PressableState extends State<_Pressable> {
  double _scale = 1;
  void _set(double v) {
    if (mounted) setState(() => _scale = v);
  }

  @override
  Widget build(BuildContext context) {
    // with reduced motion the press is felt, not seen
    final still = MediaQuery.disableAnimationsOf(context);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => _set(0.96),
      onTapUp: (_) => _set(1),
      onTapCancel: () => _set(1),
      onTap: () {
        HapticFeedback.selectionClick();
        widget.onTap();
      },
      child: AnimatedScale(
        scale: still ? 1 : _scale,
        duration: Duration(milliseconds: _scale < 1 ? 90 : 240),
        curve: _scale < 1 ? Curves.easeOut : Curves.easeOutBack,
        child: widget.child,
      ),
    );
  }
}
