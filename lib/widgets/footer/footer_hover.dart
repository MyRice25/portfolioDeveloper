import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:portfolio_dev/theme/color_theme.dart';

class HoverSocialIcon extends StatefulWidget {
  final IconData icon;
  final VoidCallback? onTap;

  const HoverSocialIcon({required this.icon, this.onTap});

  @override
  State<HoverSocialIcon> createState() => HoverSocialIconState();
}

class HoverSocialIconState extends State<HoverSocialIcon> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient:
                _hover
                    ? const LinearGradient(
                      colors: [AppColors.second, Colors.orangeAccent],
                    )
                    : null,
          ),
          child: AnimatedScale(
            scale: _hover ? 1.2 : 1.0,
            duration: const Duration(milliseconds: 200),
            child: FaIcon(
              widget.icon,
              color: _hover ? Colors.black : Colors.white,
              size: 28,
            ),
          ),
        ),
      ),
    );
  }
}
