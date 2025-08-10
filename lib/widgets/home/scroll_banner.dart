import 'dart:async';

import 'package:flutter/material.dart';

class ScrollingBanner extends StatefulWidget {
  const ScrollingBanner({super.key});

  @override
  State<ScrollingBanner> createState() => _ScrollingBannerState();
}

class _ScrollingBannerState extends State<ScrollingBanner>
    with SingleTickerProviderStateMixin {
  late ScrollController _scrollController;
  double scrollSpeed = 1.0;
  Timer? _timer;
  bool _running = true;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startScrolling();
    });
  }

  void _startScrolling() async {
    _timer = Timer.periodic(const Duration(milliseconds: 16), (_) {
      if (!_running || !mounted) return;
      if (_scrollController.hasClients) {
        final current = _scrollController.offset;
        if (current <= 0) {
          _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
        } else {
          _scrollController.jumpTo(current - scrollSpeed);
        }
      }
    });
  }

  List<Widget> _buildItems() {
    const itemSpacing = SizedBox(width: 44);
    return [
      itemSpacing,
      _buildTech('androidstudio.png', 'Android Studio'),
      itemSpacing,
      _buildTech('visualstudiocode.png', 'Visual Studio Code'),
      itemSpacing,
      _buildTech('jetbrains.png', 'JetBrains'),
      itemSpacing,
      _buildTech('webstorm.png', 'WebStorm'),
      itemSpacing,
      _buildTech('git.png', 'GitHub'),
    ];
  }

  Widget _buildTech(String icon, String label) {
    return Row(
      children: [
        Image.asset('assets/icons/$icon', width: 24, height: 24),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _running = false;
    _timer?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;
    final screenWidth = MediaQuery.of(context).size.width;
    return Column(
      children: [
        const Divider(height: 1, thickness: 1, color: Colors.blueGrey),
        Container(
          height: 44,
          width: screenWidth * 0.9,
          decoration: BoxDecoration(color: Colors.transparent),
          padding: EdgeInsets.symmetric(horizontal: isMobile ? 2 : 320),
          child: Center(
            child: ListView.builder(
              controller: _scrollController,
              scrollDirection: Axis.horizontal,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                final items = _buildItems();
                return Row(children: items);
              },
              itemCount: 1000,
            ),
          ),
        ),
        const Divider(height: 1, thickness: 1, color: Colors.blueGrey),
      ],
    );
  }
}
