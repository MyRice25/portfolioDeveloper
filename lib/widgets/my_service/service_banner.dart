import 'dart:async';

import 'package:flutter/material.dart';
import 'package:portfolio_dev/theme/color_theme.dart';

class ServiceBanner extends StatefulWidget {
  const ServiceBanner({super.key});

  @override
  State<ServiceBanner> createState() => _ServiceBannerRightState();
}

class _ServiceBannerRightState extends State<ServiceBanner>
    with SingleTickerProviderStateMixin {
  late ScrollController _scrollController;
  double scrollSpeed = 0.8;

  late final List<Widget> _items;
  Timer? _timer;
  bool _running = true;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _items = List.generate(30, (_) => _buildItems()).expand((e) => e).toList();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _scrollController.hasClients) {
        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
        _startScrolling();
      }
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
      _buildTech(Icons.stars_outlined, 'Icons'),
      itemSpacing,
      _buildTech(Icons.search_rounded, 'Search'),
      itemSpacing,
      _buildTech(Icons.podcasts_rounded, 'Posters'),
      itemSpacing,
      _buildTech(Icons.music_video_rounded, 'Music'),
      itemSpacing,
      _buildTech(Icons.code_rounded, 'Custom Code'),
      itemSpacing,
      _buildTech(Icons.copy_all_rounded, 'Copy Writing'),
      itemSpacing,
      _buildTech(Icons.web_rounded, 'Landing Page'),
      itemSpacing,
      _buildTech(Icons.settings_input_component_rounded, 'Component'),
      itemSpacing,
      _buildTech(Icons.design_services_outlined, 'UI/UX'),
    ];
  }

  Widget _buildTech(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, size: 24, color: AppColors.second),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(fontSize: 14, color: Colors.white)),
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
          padding: EdgeInsets.symmetric(horizontal: isMobile ? 2 : 320),
          child: ListView.builder(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            reverse: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) => _items[index % _items.length],
            itemCount: _items.length,
          ),
        ),
        const Divider(height: 1, thickness: 1, color: Colors.blueGrey),
      ],
    );
  }
}
