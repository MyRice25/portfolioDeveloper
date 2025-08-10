import 'package:flutter/material.dart';

class AnimatedShowOverlay extends StatefulWidget {
  final bool show;
  final Widget child;
  final Duration duration;

  const AnimatedShowOverlay({
    super.key,
    required this.show,
    required this.child,
    this.duration = const Duration(milliseconds: 500),
  });

  @override
  State<AnimatedShowOverlay> createState() => _AnimatedShowOverlayState();
}

class _AnimatedShowOverlayState extends State<AnimatedShowOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacity;
  late Animation<double> _scale;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: widget.duration, vsync: this);

    _opacity = Tween<double>(begin: 0, end: 1).animate(_controller);
    _scale = Tween<double>(
      begin: 0.95,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    if (widget.show) {
      _controller.forward();
    }
  }

  @override
  void didUpdateWidget(covariant AnimatedShowOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.show != oldWidget.show) {
      widget.show ? _controller.forward() : _controller.reverse();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(
        position: _slide,
        child: ScaleTransition(
          scale: _scale,
          child: IgnorePointer(ignoring: !widget.show, child: widget.child),
        ),
      ),
    );
  }
}
