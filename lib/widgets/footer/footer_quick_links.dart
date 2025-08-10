import 'package:flutter/material.dart';
import 'package:portfolio_dev/theme/color_theme.dart';

class FooterLink {
  final String label;
  final VoidCallback? onTap;
  const FooterLink(this.label, {this.onTap});
}

class FooterQuickLinks extends StatelessWidget {
  final List<FooterLink> links;
  final String heading;
  final bool dense;

  const FooterQuickLinks({
    super.key,
    required this.links,
    this.heading = "𝘘𝘶𝘪𝘤𝘬 𝘓𝘪𝘯𝘬𝘴",
    this.dense = false,
  });

  @override
  Widget build(BuildContext context) {
    final gap = dense ? 4.0 : 8.0;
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
        SizedBox(height: gap + 2),
        ...links.map(
          (l) => Padding(
            padding: EdgeInsets.symmetric(vertical: gap / 2),
            child: _HoverLinkItem(
              label: l.label,
              onTap: l.onTap,
            ),
          ),
        ),
      ],
    );
  }
}

class _HoverLinkItem extends StatefulWidget {
  final String label;
  final VoidCallback? onTap;

  const _HoverLinkItem({
    required this.label,
    this.onTap,
  });

  @override
  State<_HoverLinkItem> createState() => _HoverLinkItemState();
}

class _HoverLinkItemState extends State<_HoverLinkItem> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 200),
          style: TextStyle(
            color: _hover ? AppColors.second : Colors.white,
            fontSize: 16,
            decoration: _hover ? TextDecoration.underline : TextDecoration.none,
          ),
          child: Text(widget.label),
        ),
      ),
    );
  }
}
