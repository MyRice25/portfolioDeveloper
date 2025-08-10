import 'package:flutter/material.dart';
import 'package:portfolio_dev/theme/color_theme.dart';

class NotifyPillButton extends StatefulWidget {
  
  const NotifyPillButton({super.key, required this.onPressed});
  final VoidCallback onPressed;

  @override
  State<NotifyPillButton> createState() => _NotifyPillButtonState();
}

class _NotifyPillButtonState extends State<NotifyPillButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedScale(
        duration: const Duration(milliseconds: 200),
        scale: _isHovered ? 1.05 : 1.0,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: _isHovered ? AppColors.second : Colors.white,
              width: 2,
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: InkWell(
            onTap: widget.onPressed,
            borderRadius: BorderRadius.circular(16),
            child: ShaderMask(
              shaderCallback: (bounds) {
                return LinearGradient(
                  colors:
                      _isHovered
                          ? AppColors.primaryBackground
                          : [Colors.white, Colors.white],
                ).createShader(bounds);
              },
              blendMode: BlendMode.srcIn,
              child: const Text(
                '𝘎𝘦𝘵 𝘕𝘰𝘵𝘪𝘧𝘪𝘦𝘥',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
