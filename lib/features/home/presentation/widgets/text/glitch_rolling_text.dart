import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

class GlitchRollingText extends StatefulWidget {
  final List<String> words;
  final Widget Function(String word) textBuilder;
  final double height;
  final Duration displayDuration;
  final Duration transitionDuration;
  final Color accentColor;
  final Color secondaryColor;

  const GlitchRollingText({
    super.key,
    required this.words,
    required this.textBuilder,
    required this.height,
    this.displayDuration = const Duration(milliseconds: 2500),
    this.transitionDuration = const Duration(milliseconds: 600),
    this.accentColor = const Color(0xFFC12676),
    this.secondaryColor = const Color(0xFF39D9DF),
  }) : assert(words.length > 0);

  @override
  State<GlitchRollingText> createState() => _GlitchRollingTextState();
}

class _GlitchRollingTextState extends State<GlitchRollingText>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  Timer? _timer;

  int _currentIndex = 0;
  int _nextIndex = 0;

  bool _isTransitioning = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: widget.transitionDuration,
    );

    _scheduleNextWord();
  }

  void _scheduleNextWord() {
    _timer?.cancel();

    if (widget.words.length <= 1) return;

    _timer = Timer(
      widget.displayDuration,
      _changeWord,
    );
  }

  Future<void> _changeWord() async {
    if (!mounted || _isTransitioning) return;

    if (MediaQuery.maybeOf(context)?.disableAnimations == true) {
      return;
    }

    setState(() {
      _nextIndex = (_currentIndex + 1) % widget.words.length;
      _isTransitioning = true;
    });

    try {
      await _controller.forward(from: 0).orCancel;
    } on TickerCanceled {
      return;
    }

    if (!mounted) return;

    setState(() {
      _currentIndex = _nextIndex;
      _isTransitioning = false;
    });

    _controller.reset();
    _scheduleNextWord();
  }

  @override
  void didUpdateWidget(covariant GlitchRollingText oldWidget) {
    super.didUpdateWidget(oldWidget);

    _controller.duration = widget.transitionDuration;

    if (oldWidget.words.length != widget.words.length) {
      _controller.stop();
      _controller.reset();

      _currentIndex = 0;
      _nextIndex = 0;
      _isTransitioning = false;

      _scheduleNextWord();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  Widget _buildGlitchText(
    String word,
    double intensity,
    double progress,
  ) {
    final jitter = math.sin(progress * math.pi * 24) * intensity * 4;

    return Stack(
      alignment: Alignment.centerLeft,
      clipBehavior: Clip.none,
      children: [
        if (intensity > 0.01) ...[
          Transform.translate(
            offset: Offset(-4 * intensity, 0),
            child: Opacity(
              opacity: intensity * 0.65,
              child: ColorFiltered(
                colorFilter: ColorFilter.mode(
                  widget.secondaryColor,
                  BlendMode.srcIn,
                ),
                child: widget.textBuilder(word),
              ),
            ),
          ),
          Transform.translate(
            offset: Offset(4 * intensity, 0),
            child: Opacity(
              opacity: intensity * 0.65,
              child: ColorFiltered(
                colorFilter: ColorFilter.mode(
                  widget.accentColor,
                  BlendMode.srcIn,
                ),
                child: widget.textBuilder(word),
              ),
            ),
          ),
        ],
        Transform.translate(
          offset: Offset(jitter, 0),
          child: widget.textBuilder(word),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      child: ClipRect(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            if (!_isTransitioning) {
              return Align(
                alignment: Alignment.centerLeft,
                child: widget.textBuilder(
                  widget.words[_currentIndex],
                ),
              );
            }

            final progress = _controller.value;

            final slideProgress = Curves.easeInOutCubic.transform(progress);

            final glitchIntensity = math
                .pow(
                  math.sin(progress * math.pi),
                  3,
                )
                .toDouble();

            return Stack(
              alignment: Alignment.centerLeft,
              clipBehavior: Clip.hardEdge,
              children: [
                // Previous word: moves upwards.
                Transform.translate(
                  offset: Offset(
                    0,
                    -widget.height * slideProgress,
                  ),
                  child: _buildGlitchText(
                    widget.words[_currentIndex],
                    glitchIntensity,
                    progress,
                  ),
                ),

                // Next word: enters from below.
                Transform.translate(
                  offset: Offset(
                    0,
                    widget.height * (1 - slideProgress),
                  ),
                  child: _buildGlitchText(
                    widget.words[_nextIndex],
                    glitchIntensity,
                    progress,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
