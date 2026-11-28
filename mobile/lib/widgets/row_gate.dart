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

/// how many rows, from the newest, may be built. all of them unless a
/// reveal is under way; the first read starts one or skips it
class RowReveal extends ValueNotifier<int> {
  RowReveal() : super(_all);

  static const _all = 1 << 30;

  bool _alive = true;
  bool _decided = false;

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
  void skip() => _decided = true;

  void _next() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (!_alive || value >= _all) return;
      final n = value + kRevealStep;
      value = n >= kRevealMost ? _all : n;
      if (!done) _next();
    });
    // a short thread has no row left to ask for the next frame
    SchedulerBinding.instance.ensureVisualUpdate();
  }

  @override
  void dispose() {
    _alive = false;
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
