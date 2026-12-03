import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class SmoothScroll extends StatefulWidget {
  final Widget child;
  final ScrollController? controller;
  final double scrollSpeed;
  final Duration duration;
  final Curve curve;

  const SmoothScroll({
    super.key,
    required this.child,
    this.controller,
    this.scrollSpeed = 1.0,
    this.duration = const Duration(milliseconds: 350),
    this.curve = Curves.easeOutCubic,
  });

  @override
  State<SmoothScroll> createState() => _SmoothScrollState();
}

class _SmoothScrollState extends State<SmoothScroll> {
  late ScrollController _controller;

  double? _targetOffset;
  int _animationId = 0;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? ScrollController();
  }

  @override
  void didUpdateWidget(covariant SmoothScroll oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.controller != widget.controller) {
      _animationId++;
      _targetOffset = null;

      if (oldWidget.controller == null) {
        _controller.dispose();
      }

      _controller = widget.controller ?? ScrollController();
    }
  }

  @override
  void dispose() {
    _animationId++;

    if (widget.controller == null) {
      _controller.dispose();
    }

    super.dispose();
  }

  void _onPointerSignal(PointerSignalEvent event) {
    if (event is! PointerScrollEvent) return;
    if (event.kind != PointerDeviceKind.mouse) return;
    if (!_controller.hasClients) return;
    if (event.scrollDelta.dy == 0) return;

    GestureBinding.instance.pointerSignalResolver.register(
      event,
      (resolvedEvent) {
        if (!mounted || !_controller.hasClients) return;

        final position = _controller.position;

        final currentOffset = _targetOffset ?? position.pixels;

        final target =
            (currentOffset + event.scrollDelta.dy * widget.scrollSpeed)
                .clamp(
                  position.minScrollExtent,
                  position.maxScrollExtent,
                )
                .toDouble();

        _targetOffset = target;

        final animationId = ++_animationId;

        _controller
            .animateTo(
          target,
          duration: widget.duration,
          curve: widget.curve,
        )
            .whenComplete(() {
          if (!mounted || animationId != _animationId) {
            return;
          }

          _targetOffset = null;
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: _controller,
      physics: const NeverScrollableScrollPhysics(),
      child: Listener(
        onPointerSignal: _onPointerSignal,
        child: widget.child,
      ),
    );
  }
}
