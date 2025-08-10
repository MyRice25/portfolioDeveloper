import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:portfolio_dev/theme/color_theme.dart';
import 'package:portfolio_dev/utils/link_url.dart';

class ContactInfo extends StatelessWidget {
  const ContactInfo({super.key});

  Widget _infoRow(IconData icon, String text, {VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            ShaderMask(
              shaderCallback:
                  (bounds) => LinearGradient(
                    colors: AppColors.primaryBackground,
                  ).createShader(bounds),
              blendMode: BlendMode.srcIn,
              child: Icon(icon, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                text,
                style: const TextStyle(color: Colors.white70, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _social(IconData icon, String url) {
    return IconButton(
      onPressed: () => launchAppUrl(url),
      icon: ShaderMask(
        shaderCallback:
            (bounds) => LinearGradient(
              colors: AppColors.primaryBackground,
            ).createShader(bounds),
        blendMode: BlendMode.srcIn,
        child: FaIcon(icon, color: Colors.white, size: 20),
      ),
      
    );
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Contact information',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _infoRow(Icons.email_outlined, 'mypangao@gmail.com'),
          _infoRow(Icons.phone_rounded, '+84 332 186 809'),
          _infoRow(
            Icons.location_on_outlined,
            '248 Bui Thi Xuan, Tan Son Hoa ward',
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _social(
                FontAwesomeIcons.linkedin,
                'https://www.linkedin.com/in/m%E1%BB%B9-b%C3%B9i-023513233/',
              ),
              _social(FontAwesomeIcons.github, 'https://github.com/MyRice25'),
              _social(FontAwesomeIcons.instagram, 'https://instagram.com'),
            ],
          ),
        ],
      ),
    );
  }
}
