import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:portfolio_dev/models/project/project_model.dart';
import 'package:portfolio_dev/pages/project/project_all/project_see_all.dart';
import 'package:portfolio_dev/pages/project/project_btn.dart';
import 'package:portfolio_dev/pages/project/project_card.dart';
import 'package:portfolio_dev/theme/color_theme.dart';
import 'package:portfolio_dev/widgets/my_service/service_btn.dart';

class ProjectPage extends StatelessWidget {
  final bool isMobile;
  final VoidCallback? onContactTap;

  const ProjectPage({super.key, required this.isMobile, this.onContactTap});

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
                        '𝕄𝕪 ℙ𝕣𝕠𝕛𝕖𝕔𝕥𝕤',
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
                    'Showcase of some of my recent sleek Mobile app',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.copyWith(color: Colors.white70),
                  ),
                  const SizedBox(height: 16),
                  SeeAllProject(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ProjectSeeAll(),
                        ),
                      );
                    },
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
                        '𝕄𝕪 ℙ𝕣𝕠𝕛𝕖𝕔𝕥𝕤',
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
                          'Showcase of some of my recent sleek Mobile app',
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(color: Colors.white70),
                        ),
                      ),
                      SeeAllProject(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ProjectSeeAll(),
                            ),
                          );
                        },
                      ),
                      const SizedBox(width: 16),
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
                projectList
                    .map(
                      (project) => ProjectCard(
                        projectModel: project,
                        isMobile: isMobile,
                      ),
                    )
                    .toList(),
          ),
        ],
      ),
    );
  }
}
