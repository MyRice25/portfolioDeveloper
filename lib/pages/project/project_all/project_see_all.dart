import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:portfolio_dev/models/project/project_model.dart';
import 'package:portfolio_dev/pages/project/project_all/project_card_all.dart';
import 'package:portfolio_dev/theme/color_theme.dart';
import 'package:portfolio_dev/utils/link_url.dart';
import 'package:portfolio_dev/widgets/animation/animated_fade_in.dart';
import 'package:portfolio_dev/widgets/custom_nav_bar.dart';
import 'package:portfolio_dev/widgets/footer/footer_page.dart';
import 'package:portfolio_dev/widgets/my_service/service_btn.dart';

class ProjectSeeAll extends StatelessWidget {
  const ProjectSeeAll({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;
    return Scaffold(
      body: SizedBox.expand(
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                'assets/images/background1.jpg',
                fit: BoxFit.cover,
              ),
            ),
            Positioned.fill(
              top: isMobile ? 132 : 100,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: isMobile ? 8 : 16),
                    isMobile
                        //mobile
                        ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              child: Row(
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
                                  SizedBox(width: 8),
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
                            ),
                            const SizedBox(height: 16),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              child: Text(
                                'Discover Project That Inspire Success',
                                style: Theme.of(context).textTheme.bodyLarge
                                    ?.copyWith(color: Colors.white70),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              child: HoverContactButton(
                                onPressed: () {
                                  Navigator.pushNamed(
                                    context,
                                    '/',
                                    arguments: 'contact',
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: 24),
                            StaggeredGrid.count(
                              crossAxisCount: isMobile ? 1 : 2,
                              mainAxisSpacing: 16,
                              crossAxisSpacing: 16,
                              children:
                                  projectList
                                      .map(
                                        (project) => ProjectCardAll(
                                          projectModel: project,
                                          isMobile: isMobile,
                                        ),
                                      )
                                      .toList(),
                            ),
                          ],
                        )
                        // Wed
                        : Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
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
                                SizedBox(width: 8),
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
                            const SizedBox(height: 24),
                            Text(
                              'Discover Project That Inspire Success',
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(color: Colors.white70),
                            ),
                            const SizedBox(height: 24),
                            HoverContactButton(
                              onPressed: () {
                                Navigator.pushNamed(
                                  context,
                                  '/',
                                  arguments: 'contact',
                                );
                              },
                            ),
                            const SizedBox(height: 32),
                            StaggeredGrid.count(
                              crossAxisCount: isMobile ? 1 : 1,
                              mainAxisSpacing: 16,
                              crossAxisSpacing: 16,
                              children:
                                  projectList
                                      .map(
                                        (project) => ProjectCardAll(
                                          projectModel: project,
                                          isMobile: isMobile,
                                        ),
                                      )
                                      .toList(),
                            ),
                          ],
                        ),
                    SizedBox(height: 24),
                    LazyFadeIn(
                      child: AppFooter(
                        isMobile: isMobile,
                        onHome:
                            () => Navigator.pushNamed(
                              context,
                              '/',
                              arguments: 'home',
                            ),
                        onProjects:
                            () => Navigator.pushNamed(
                              context,
                              '/',
                              arguments: 'project',
                            ),
                        onBlog:
                            () => Navigator.pushNamed(
                              context,
                              '/',
                              arguments: 'blog',
                            ),
                        onContact:
                            () => Navigator.pushNamed(
                              context,
                              '/',
                              arguments: 'contact',
                            ),
                        onFacebook:
                            () => launchAppUrl('https://facebook.com/...'),
                        onLinkedIn:
                            () => launchAppUrl('https://linkedin.com/in/...'),
                        onGithub: () => launchAppUrl('https://github.com/...'),
                        onCode: () => launchAppUrl('https://github.com/...'),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            CustomNavbar(
              onHomeTap:
                  () => Navigator.pushNamed(context, '/', arguments: 'home'),
              onProjectTap:
                  () => Navigator.pushNamed(context, '/', arguments: 'project'),
              onBlogTap:
                  () => Navigator.pushNamed(context, '/', arguments: 'blog'),
              onContactTap:
                  () => Navigator.pushNamed(context, '/', arguments: 'contact'),
              onGithub: () => launchAppUrl('https://github.com/MyRice25'),
              onLinkedIn:
                  () => launchAppUrl(
                    'https://www.linkedin.com/in/m%E1%BB%B9-b%C3%B9i-023513233/',
                  ),
              onInstagram: () => launchAppUrl('https://instagram.com'),
            ),
          ],
        ),
      ),
    );
  }
}
