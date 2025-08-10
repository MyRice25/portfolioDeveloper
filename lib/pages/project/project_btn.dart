import 'package:flutter/material.dart';
import 'package:portfolio_dev/theme/color_theme.dart';

class SeeAllProject extends StatefulWidget {
  const SeeAllProject({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  State<SeeAllProject> createState() => _SeeAllProjectState();
}

class _SeeAllProjectState extends State<SeeAllProject> {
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
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: _isHovered ? AppColors.second : AppColors.second,
              width: 2,
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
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
                '𝘚𝘦𝘦 𝘈𝘭𝘭 𝘗𝘳𝘰𝘫𝘦𝘤𝘵',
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
