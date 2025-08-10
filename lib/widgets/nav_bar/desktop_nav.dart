import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:portfolio_dev/theme/color_theme.dart';
import 'package:portfolio_dev/widgets/nav_bar/text_item_nav_bar.dart';
import 'package:url_launcher/url_launcher.dart';

class buildDesktopNav extends StatelessWidget {
  final VoidCallback? onHomeTap;
  final VoidCallback? onProjectTap;
  final VoidCallback? onBlogTap;
  final VoidCallback? onContactTap;
  const buildDesktopNav({
    super.key,
    this.onProjectTap,
    this.onBlogTap,
    this.onHomeTap,
    this.onContactTap,
  });

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      alignment: Alignment.topCenter,
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 24,
            runSpacing: 16,
            children: [
              // Logo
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
                      Flexible(
                        child: Text(
                          'M͙x͙P͙o͙r͙t͙f͙o͙l͙i͙o͙',
                          style: TextStyle(
                            fontSize: 18,
                            color: AppColors.second,
                            fontWeight: FontWeight.bold,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 32,),
              TextItemNavBar(title: "Home", onTap: onHomeTap),
              TextItemNavBar(title: "Project", onTap: onProjectTap),
              TextItemNavBar(title: "Blog", onTap: onBlogTap),
              TextItemNavBar(title: "Contact", onTap: onContactTap),
              GestureDetector(
                onTap:
                    () => _launchUrl(
                      'https://www.linkedin.com/in/m%E1%BB%B9-b%C3%B9i-023513233/',
                    ),
                child: const FaIcon(
                  FontAwesomeIcons.linkedin,
                  size: 18,
                  color: AppColors.second,
                ),
              ),

              GestureDetector(
                onTap: () => _launchUrl('https://github.com/MyRice25'),
                child: const FaIcon(
                  FontAwesomeIcons.github,
                  size: 18,
                  color: AppColors.second,
                ),
              ),

              GestureDetector(
                onTap: () => _launchUrl('https://www.instagram.com/'),
                child: const FaIcon(
                  FontAwesomeIcons.instagram,
                  size: 18,
                  color: AppColors.second,
                ),
              ),

              Container(
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(40),
                ),
                child: ElevatedButton(
                  onPressed: () {
                    onContactTap?.call();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                  ),
                  child: const Text(
                    "𝙃𝙞𝙧𝙚 𝙈𝙚!",
                    style: TextStyle(fontSize: 14),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
