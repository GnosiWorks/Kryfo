// SPDX-License-Identifier: GPL-3.0-or-later
// a thread's first rows come in over a few frames, newest first: the frame
// that shows a long chat builds a handful of bubbles, not a screenful
import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

/// rows let in by the first frame, and by each one after it
const kRevealStep = 3;

/// past this many every row is in: the list builds only what it shows
const kRevealMost = 32;

/// frames after the last rows before what waits on them runs: the list's
/// fade is nearly over by then
const kRevealSettle = 6;

/// how many rows, from the newest, may be built. all of them unless a
/// reveal is under way; the first read starts one or skips it. until then
/// and until it ends, what asked to wait for the rows waits
class RowReveal extends ValueNotifier<int> {
  RowReveal() : super(_all);

  static const _all = 1 << 30;

  final _then = <VoidCallback>[];
  bool _alive = true;
  bool _decided = false;
  bool _settled = false;

  /// every row is in
  bool get done => value >= _all;

  /// [kRevealStep] rows now, as many more each frame after
  void start() {
    if (_decided) return;
    _decided = true;
    value = kRevealStep;
    _next();
  }

  /// no reveal: every row as it comes
  void skip() {
    if (_decided) return;
    _decided = true;
    _flush();
  }

  void _next([int after = 0]) {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (!_alive) return;
      if (done) {
        after < kRevealSettle ? _next(after + 1) : _flush();
        return;
      }
      final n = value + kRevealStep;
      value = n >= kRevealMost ? _all : n;
      _next();
    });
    // a short thread has no row left to ask for the next frame
    SchedulerBinding.instance.ensureVisualUpdate();
  }

  /// [f] once the rows are in and a few frames past: at once after that
  void whenDone(VoidCallback f) => _settled ? f() : _then.add(f);

  void _flush() {
    _settled = true;
    final waiting = List.of(_then);
    _then.clear();
    for (final f in waiting) {
      f();
    }
  }

  // what waited still runs when the chat goes first
  @override
  void dispose() {
    _alive = false;
    _flush();
    super.dispose();
  }
}

/// row [index], counted from the newest, built once [reveal] lets it in.
/// nothing until then; once in it stays in
class RowGate extends StatefulWidget {
  final ValueListenable<int> reveal;
  final int index;
  final WidgetBuilder builder;
  const RowGate({
    super.key,
    required this.reveal,
    required this.index,
    required this.builder,
  });

  @override
  State<RowGate> createState() => _RowGateState();
}

class _RowGateState extends State<RowGate> {
  late bool _open = widget.index < widget.reveal.value;

  @override
  void initState() {
    super.initState();
    if (!_open) widget.reveal.addListener(_moved);
  }

  @override
  void didUpdateWidget(RowGate old) {
    super.didUpdateWidget(old);
    if (!identical(old.reveal, widget.reveal)) {
      old.reveal.removeListener(_moved);
      if (!_open) widget.reveal.addListener(_moved);
    }
    if (!_open && widget.index < widget.reveal.value) {
      _open = true;
      widget.reveal.removeListener(_moved);
    }
  }

  // only the rows let in now build again, never the ones already in
  void _moved() {
    if (widget.index >= widget.reveal.value) return;
    widget.reveal.removeListener(_moved);
    setState(() => _open = true);
  }

  @override
  void dispose() {
    widget.reveal.removeListener(_moved);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      _open ? widget.builder(context) : const SizedBox.shrink();
}
