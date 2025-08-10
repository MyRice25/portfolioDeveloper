import 'package:flutter/material.dart';
import 'package:portfolio_dev/theme/color_theme.dart';

class AboutMeSection extends StatelessWidget {
  const AboutMeSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: isMobile ? 24 : 64,
        horizontal: isMobile ? 24 : 300,
      ),
      child:
          isMobile
              ? Column(
                // Mobile
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  avtImgWidget(context, isMobile),
                  const SizedBox(height: 24),
                  buildTextContent(context, isMobile),
                ],
              )
              : Row(
                // web
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  avtImgWidget(context, isMobile),
                  const SizedBox(width: 24),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [buildTextContent(context, isMobile)],
                    ),
                  ),
                ],
              ),
    );
  }

  Widget avtImgWidget(BuildContext context, bool isMobile) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.asset(
        'assets/images/avatar.png',
        width: 200,
        height: 200,
        fit: BoxFit.cover,
      ),
    );
  }

  Widget buildTextContent(BuildContext context, bool isMobile) {
    return Column(
      crossAxisAlignment:
          isMobile ? CrossAxisAlignment.start : CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              '𝔸𝕓𝕠𝕦𝕥 𝕄𝕖',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: AppColors.second,
                fontWeight: FontWeight.bold,
              ),
              textAlign: isMobile ? TextAlign.center : TextAlign.center,
            ),
            SizedBox(width: 8),
            ShaderMask(
              shaderCallback:
                  (bounds) => LinearGradient(
                    colors: AppColors.primaryBackground,
                  ).createShader(bounds),
              blendMode: BlendMode.srcIn,
              child: Image.asset(
                'assets/images/star.png',
                width: 24,
                height: 24,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          '"I turn my ideas into results!"',
          style: TextStyle(
            fontStyle: FontStyle.italic,
            fontSize: 16,
            color: Colors.white70,
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          "Hi! I'm South American, with almost 1 year of experience as a Mobile Developer. "
          "Bachelor of Information Technology from Greenwich University in Vietnam."
          "My learning and working journey is a technological exploration of Mobile applications. ",
          style: TextStyle(color: Colors.white70),
        ),
        const SizedBox(height: 8),
        const Text(
          "I started my study and work career with a deep interest in technologies "
          "communication and make systems more efficient.",
          style: TextStyle(color: Colors.white70),
        ),
        const SizedBox(height: 8),
        const Text(
          "I’m eager to connect with like-minded individuals who share my passion for technology and innovation. "
          "Let’s collaborate and build something amazing together!",
          style: TextStyle(color: Colors.white70),
        ),
      ],
    );
  }
}
