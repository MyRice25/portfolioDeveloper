import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:portfolio_dev/theme/color_theme.dart';
import 'package:portfolio_dev/widgets/footer/footer_hover.dart'; // HoverSocialIcon

class FooterSocialItem {
  final IconData icon;
  final VoidCallback? onTap;
  const FooterSocialItem(this.icon, {this.onTap});
}

class FooterSocialSection extends StatelessWidget {
  final String heading;
  final List<FooterSocialItem> items;
  final double spacing;
  final double runSpacing;

  const FooterSocialSection({
    super.key,
    this.heading = "𝘍𝘰𝘭𝘭𝘰𝘸 𝘔𝘦",
    required this.items,
    this.spacing = 12,
    this.runSpacing = 12,
  });

  factory FooterSocialSection.defaultItems({Key? key}) {
    return FooterSocialSection(
      key: key,
      items:  [
        FooterSocialItem(FontAwesomeIcons.facebook,),
        FooterSocialItem(FontAwesomeIcons.linkedin),
        FooterSocialItem(FontAwesomeIcons.github),
        FooterSocialItem(FontAwesomeIcons.code),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          heading,
          style: const TextStyle(
            fontSize: 18,
            color: AppColors.second,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: spacing,
          runSpacing: runSpacing,
          children: items
              .map((e) => HoverSocialIcon(
                    icon: e.icon,
                    onTap: e.onTap,
                  ))
              .toList(),
        ),
      ],
    );
  }
}
