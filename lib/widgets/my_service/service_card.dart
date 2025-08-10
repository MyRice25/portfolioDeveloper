import 'package:flutter/material.dart';
import 'package:portfolio_dev/models/service_model.dart';
import 'package:portfolio_dev/theme/color_theme.dart';
import 'package:portfolio_dev/widgets/my_service/service_scroll_banner.dart';

class ServiceCard extends StatelessWidget {
  final ServiceModel service;
  final bool isMobile;

  const ServiceCard({super.key, required this.service, required this.isMobile});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isMobile ? double.infinity : 300,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.second),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ShaderMask(
                shaderCallback:
                    (bounds) => LinearGradient(
                      colors: AppColors.primaryBackground,
                    ).createShader(bounds),
                blendMode: BlendMode.srcIn,
                child: Icon(service.icon, size: 24, color: Colors.white),
              ),
              const SizedBox(width: 8),
              ShaderMask(
                shaderCallback:
                    (bounds) => LinearGradient(
                      colors: AppColors.primaryBackground,
                    ).createShader(bounds),
                blendMode: BlendMode.srcIn,
                child: Text(
                  service.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            service.description,
            style: const TextStyle(color: Colors.white70, height: 1.5),
          ),
          if (service.imageList.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxHeight: 250,
                    minHeight: 100,
                  ),
                  child: ScrollingBanner(imageAssets: service.imageList),
                ),
              ),
            )
          else if (service.imageAsset != null && service.imageAsset!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: SizedBox(
                  height: 250,
                  width: double.infinity,
                  child: Image.asset(service.imageAsset!, fit: BoxFit.cover),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
