import 'dart:async';
import 'package:flutter/material.dart';

class ScrollingBanner extends StatefulWidget {
  final List<String> imageAssets;

  const ScrollingBanner({super.key, required this.imageAssets});

  @override
  State<ScrollingBanner> createState() => _ScrollingBannerState();
}

class _ScrollingBannerState extends State<ScrollingBanner> {
  late ScrollController _controller;
  double _scrollPosition = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _controller = ScrollController();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_controller.hasClients && _controller.position.maxScrollExtent > 0) {
        _startAutoScroll();
      }
    });
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(milliseconds: 30), (_) {
      if (!mounted || !_controller.hasClients) return;

      _scrollPosition += 1;

      final maxExtent = _controller.position.maxScrollExtent;

      if (_scrollPosition >= maxExtent) {
        _scrollPosition = 0;
        _controller.jumpTo(0);
      } else {
        _controller.jumpTo(_scrollPosition);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        controller: _controller,
        scrollDirection: Axis.horizontal,
        itemCount: null,
        itemBuilder: (context, index) {
          final image = widget.imageAssets[index % widget.imageAssets.length];
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(image, width: 200, fit: BoxFit.cover),
            ),
          );
        },
      ),
    );
  }
}
