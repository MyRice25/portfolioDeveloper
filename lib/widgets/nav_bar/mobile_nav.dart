import 'package:flutter/material.dart';
import 'package:portfolio_dev/theme/color_theme.dart';

class buildMobileNav extends StatelessWidget {
  final VoidCallback toggleMenu;
  final VoidCallback? onHomeTap;
  const buildMobileNav({super.key, required this.toggleMenu, this.onHomeTap});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: onHomeTap,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        'assets/images/logo.png',
                        height: 32,
                        width: 32,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'M͙x͙P͙o͙r͙t͙f͙o͙l͙i͙o͙',
                        style: TextStyle(
                          color: AppColors.second,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              IconButton(
                onPressed: toggleMenu,
                icon: ShaderMask(
                  shaderCallback: (bounds) {
                    return LinearGradient(
                      colors: AppColors.primaryBackground,
                    ).createShader(bounds);
                  },
                  child: const Icon(
                    Icons.menu_rounded,
                    size: 30,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
