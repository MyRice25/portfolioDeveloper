import 'package:flutter/material.dart';
import 'package:portfolio_dev/theme/color_theme.dart';

class ProjectBtnView extends StatefulWidget {
  const ProjectBtnView({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  State<ProjectBtnView> createState() => _ProjectBtnViewState();
}

class _ProjectBtnViewState extends State<ProjectBtnView> {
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
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: InkWell(
            onTap: widget.onPressed,
            borderRadius: BorderRadius.circular(8),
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
                '𝘝𝘪𝘦𝘸 𝘗𝘳𝘰𝘫𝘦𝘤𝘵',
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
