import 'package:flutter/material.dart';
import 'package:portfolio_dev/theme/color_theme.dart';

class TextItemNavBar extends StatefulWidget {
  final String title;
  final VoidCallback? onTap;

  final bool center;

  const TextItemNavBar({
    super.key,
    required this.title,

    this.onTap,
    this.center = false,
  });

  @override
  State<TextItemNavBar> createState() => _TextItemNavBarState();
}

class _TextItemNavBarState extends State<TextItemNavBar> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: isHovered ? AppColors.second : Colors.white,
            decoration:
                isHovered ? TextDecoration.underline : TextDecoration.none,
            decorationColor: AppColors.second,
            decorationThickness: 1.5,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            child: Text(
              widget.title,
              textAlign: widget.center ? TextAlign.center : TextAlign.start,
            ),
          ),
        ),
      ),
    );
  }
}
