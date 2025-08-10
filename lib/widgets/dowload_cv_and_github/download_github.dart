import 'package:flutter/material.dart';
import 'package:portfolio_dev/theme/color_theme.dart';
import 'package:url_launcher/url_launcher.dart';

class DownloadGithub extends StatefulWidget {
  final String? githubLink;
  const DownloadGithub({super.key, required this.githubLink});

  @override
  State<DownloadGithub> createState() => _DownloadGithubState();
}

class _DownloadGithubState extends State<DownloadGithub> {
  bool _isHovered = false;
  void launchURL() async {
    final Uri url = Uri.parse(widget.githubLink!);
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      throw 'Could not launch ${widget.githubLink!}';
    }
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: launchURL,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding:
              _isHovered
                  ? const EdgeInsets.all(12)
                  : const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
          decoration: BoxDecoration(
            gradient: _isHovered ? AppColors.primaryGradient : null,
            shape: _isHovered ? BoxShape.rectangle : BoxShape.rectangle,
            border: Border.all(color: Colors.white, width: 2),
            borderRadius:
                _isHovered
                    ? BorderRadius.circular(8)
                    : BorderRadius.circular(8),
          ),
          child:
              _isHovered
                  ? Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.download_rounded, color: Colors.black),
                      SizedBox(width: 8),
                      Text(
                        'Download Github',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  )
                  : const Text(
                    'Download Github',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
        ),
      ),
    );
  }
}
