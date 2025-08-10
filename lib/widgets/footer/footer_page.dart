import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:portfolio_dev/widgets/footer/footer_logo_section.dart';
import 'package:portfolio_dev/widgets/footer/footer_quick_links.dart';
import 'package:portfolio_dev/widgets/footer/footer_social_section.dart';

class AppFooter extends StatelessWidget {
  final bool isMobile;
  // link
  final VoidCallback? onHome;
  final VoidCallback? onProjects;
  final VoidCallback? onBlog;
  final VoidCallback? onContact;
  //Social
  final VoidCallback? onFacebook;
  final VoidCallback? onLinkedIn;
  final VoidCallback? onGithub;
  final VoidCallback? onCode;

  const AppFooter({
    super.key,
    required this.isMobile,
    this.onHome,
    this.onProjects,
    this.onBlog,
    this.onContact,
    this.onFacebook,
    this.onLinkedIn,
    this.onGithub,
    this.onCode,
  });

  @override
  Widget build(BuildContext context) {
    final padding = EdgeInsets.symmetric(
      horizontal: isMobile ? 20 : 80,
      vertical: 40,
    );

    final quickLinks = FooterQuickLinks(
      links: [
        FooterLink("Home", onTap: onHome),
        FooterLink("Projects", onTap: onProjects),
        FooterLink("Blog", onTap: onBlog),
        FooterLink("Contact", onTap: onContact),
      ],
    );

    final social = FooterSocialSection(
      items: [
        FooterSocialItem(FontAwesomeIcons.facebook, onTap: onFacebook),
        FooterSocialItem(FontAwesomeIcons.linkedin, onTap: onLinkedIn),
        FooterSocialItem(FontAwesomeIcons.github, onTap: onGithub),
        FooterSocialItem(FontAwesomeIcons.code, onTap: onCode),
      ],
    );

    return Container(
      color: Colors.white.withOpacity(0.09),
      padding: padding,
      child: Column(
        children: [
          isMobile
              ? _buildColumnLayout(quickLinks, social)
              : _buildRowLayout(quickLinks, social),
          const SizedBox(height: 30),
          const Divider(color: Colors.white38, thickness: 0.5),
          const SizedBox(height: 10),
          const Text(
            '© 2025 MyPortfolio. All Rights Reserved.',
            style: TextStyle(color: Colors.white60, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildRowLayout(FooterQuickLinks quick, FooterSocialSection social) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Expanded(child: FooterLogoSection()),
        Expanded(child: quick),
        Expanded(child: social),
      ],
    );
  }

  Widget _buildColumnLayout(
    FooterQuickLinks quick,
    FooterSocialSection social,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const FooterLogoSection(),
        const SizedBox(height: 20),
        quick,
        const SizedBox(height: 20),
        social,
      ],
    );
  }
}
