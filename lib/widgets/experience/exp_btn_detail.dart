import 'package:flutter/material.dart';
import 'package:portfolio_dev/theme/color_theme.dart';

class HoverTextButton extends StatefulWidget {
  final VoidCallback onPressed;
  final bool isMobile;

  const HoverTextButton({
    super.key,
    required this.onPressed,
    required this.isMobile,
  });

  @override
  State<HoverTextButton> createState() => _HoverTextButtonState();
}

class _HoverTextButtonState extends State<HoverTextButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding:
              _isHovered
                  ? const EdgeInsets.all(8)
                  : const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
          decoration: BoxDecoration(
            gradient: _isHovered ? AppColors.primaryGradient : null,
            shape: _isHovered ? BoxShape.rectangle : BoxShape.rectangle,
            border: Border.all(color: AppColors.second, width: 2),
            borderRadius:
                _isHovered
                    ? BorderRadius.circular(8)
                    : BorderRadius.circular(8),
          ),
          child:
              _isHovered
                  ? Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(
                        Icons.edit_square,
                        color: AppColors.second,
                        size: 20,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Detail',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  )
                  : const Text(
                    'Detail',
                    style: TextStyle(
                      color: AppColors.second,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
        ),
      ),
    );
  }
}
