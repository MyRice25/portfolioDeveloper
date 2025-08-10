import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:portfolio_dev/models/service_model.dart';
import 'package:portfolio_dev/theme/color_theme.dart';
import 'package:portfolio_dev/widgets/my_service/service_btn.dart';
import 'package:portfolio_dev/widgets/my_service/service_card.dart';

class MyServicesSection extends StatelessWidget {
  final bool isMobile;
  final VoidCallback? onContactTap;
  const MyServicesSection({
    super.key,
    required this.isMobile,
    this.onContactTap,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: isMobile ? 24 : 32,
        horizontal: isMobile ? 24 : 300,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          isMobile
              ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        '𝕄𝕪 𝕊𝕖𝕣𝕧𝕚𝕔𝕖𝕤',
                        style: Theme.of(
                          context,
                        ).textTheme.headlineMedium?.copyWith(
                          color: AppColors.second,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 8),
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
                  const SizedBox(height: 16),
                  Text(
                    'Explore a suite of mobile app services to elevate your brand.',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.copyWith(color: Colors.white70),
                  ),
                  const SizedBox(height: 16),
                  HoverContactButton(
                    onPressed: () {
                      onContactTap?.call();
                    },
                  ),
                ],
              )
              : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        '𝕄𝕪 𝕊𝕖𝕣𝕧𝕚𝕔𝕖𝕤',
                        style: Theme.of(
                          context,
                        ).textTheme.headlineMedium?.copyWith(
                          color: AppColors.second,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 8),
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
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Explore a suite of mobile app services to elevate your brand.',
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(color: Colors.white70),
                        ),
                      ),
                      HoverContactButton(
                        onPressed: () {
                          onContactTap?.call();
                        },
                      ),
                    ],
                  ),
                ],
              ),
          const SizedBox(height: 24),
          StaggeredGrid.count(
            crossAxisCount: isMobile ? 1 : 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            children:
                services
                    .map(
                      (service) =>
                          ServiceCard(service: service, isMobile: isMobile),
                    )
                    .toList(),
          ),
        ],
      ),
    );
  }
}
