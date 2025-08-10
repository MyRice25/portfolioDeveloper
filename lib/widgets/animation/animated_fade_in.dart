import 'dart:ui';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';

class LazyFadeIn extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final Curve curve;
  final Offset offset;
  final int delay;

  const LazyFadeIn({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 1000),
    this.curve = Curves.easeOut,
    this.offset = const Offset(0, 0.1),
    this.delay = 0,
  });

  @override
  State<LazyFadeIn> createState() => _LazyFadeInState();
}

class _LazyFadeInState extends State<LazyFadeIn>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slide;
  late Animation<double> _opacity;
  late Animation<double> _scale;
  bool _visible = false;

  bool get _isInTest {
    if (kIsWeb) return false;
    return const bool.fromEnvironment('FLUTTER_TEST');
  }

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(duration: widget.duration, vsync: this);
    _opacity = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: widget.curve));
    _scale = Tween<double>(
      begin: 0.95,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: widget.curve));

    final curved = CurvedAnimation(parent: _controller, curve: widget.curve);

    _slide = Tween<Offset>(
      begin: widget.offset,
      end: Offset.zero,
    ).animate(curved);
  }

  void _onVisibilityChanged(VisibilityInfo info) {
    if (info.visibleFraction > 0 && !_visible) {
      _visible = true;

      if (_isInTest) {
        _controller.forward();
        return;
      }

      if (widget.delay > 0) {
        Future.delayed(Duration(milliseconds: widget.delay), () {
          if (mounted) _controller.forward();
        });
      } else {
        _controller.forward();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: UniqueKey(),
      onVisibilityChanged: _onVisibilityChanged,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return SlideTransition(
            position: _slide,
            child: Opacity(
              opacity: _opacity.value,
              child: Transform.scale(
                scale: _scale.value,
                child: BackdropFilter(
                  filter: ImageFilter.blur(
                    sigmaX: (1 - _opacity.value) * 4,
                    sigmaY: (1 - _opacity.value) * 4,
                  ),
                  child: widget.child,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
