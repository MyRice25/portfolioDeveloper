import 'package:flutter/material.dart';
import 'package:portfolio_dev/theme/color_theme.dart';

class FooterLogoSection extends StatelessWidget {
  final String title;
  final String description;
  final TextStyle? titleStyle;
  final TextStyle? descriptionStyle;

  const FooterLogoSection({
    super.key,
    this.title = "M͙x͙P͙o͙r͙t͙f͙o͙l͙i͙o͙",
    this.description =
        "Explore My World of Projects, Ideas, and Inspiration\n"
        "Creating Value Through Technology and Thoughtful Design",
    this.titleStyle,
    this.descriptionStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: titleStyle ??
              const TextStyle(
                fontSize: 24,
                color: AppColors.second,
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 10),
        Text(
          description,
          style: descriptionStyle ??
              const TextStyle(
                color: Colors.white70,
                height: 1.4,
              ),
        ),
      ],
    );
  }
}
