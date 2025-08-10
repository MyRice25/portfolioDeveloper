import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:portfolio_dev/models/blog/blog_model.dart';
import 'package:portfolio_dev/pages/blog/blog_card.dart';
import 'package:portfolio_dev/pages/blog/blog_notify.dart';
import 'package:portfolio_dev/theme/color_theme.dart';

class BlogPage extends StatelessWidget {
  final bool isMobile;
  const BlogPage({super.key, required this.isMobile});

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
                        '𝕄𝕪 𝕁𝕠𝕦𝕣𝕟𝕒𝕝',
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
                    'Stay ahead of the mobile world with\nexpert insights, industry trends and practical tips.',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.copyWith(color: Colors.white70),
                  ),
                  const SizedBox(height: 16),
                  // email
                  NotifySignupField(),
                ],
              )
              : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        '𝕄𝕪 𝕁𝕠𝕦𝕣𝕟𝕒𝕝',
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
                          'Stay ahead of the mobile world with\nexpert insights, industry trends and practical tips.',
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(color: Colors.white70),
                        ),
                      ),
                      // email
                      NotifySignupField(),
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
                blog
                    .map(
                      (blog) => BlogCard(blogModel: blog, isMobile: isMobile),
                    )
                    .toList(),
          ),
        ],
      ),
    );
  }
}
