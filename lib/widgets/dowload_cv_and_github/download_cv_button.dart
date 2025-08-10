import 'package:flutter/material.dart';
import 'package:portfolio_dev/theme/color_theme.dart';
import 'package:url_launcher/url_launcher.dart';

class DownloadCVButton extends StatefulWidget {
  const DownloadCVButton({super.key});

  @override
  State<DownloadCVButton> createState() => _DownloadCVButtonState();
}

class _DownloadCVButtonState extends State<DownloadCVButton> {
  bool _isHovered = false;

  final String cvUrl =
      'https://drive.google.com/drive/folders/1THXRLaYzboXAvIR4RoWJIJ56dPRp2udf?dmr=1&ec=wgc-drive-globalnav-goto';
  Future<void> _downloadCV() async {
    final Uri uri = Uri.parse(cvUrl);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Không thể tải CV.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: _downloadCV,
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
                        'Download CV',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  )
                  : const Text(
                    'Download CV',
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
