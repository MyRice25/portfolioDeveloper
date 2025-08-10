import 'package:flutter/material.dart';
import 'package:portfolio_dev/theme/color_theme.dart';

class BlogView extends StatefulWidget {
  const BlogView({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  State<BlogView> createState() => _BlogViewState();
}

class _BlogViewState extends State<BlogView> {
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
          child: InkWell(
            onTap: widget.onPressed,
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
                '𝘚𝘦𝘦 𝘔𝘰𝘳𝘦',
                style: TextStyle(
                  fontSize: 12,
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
