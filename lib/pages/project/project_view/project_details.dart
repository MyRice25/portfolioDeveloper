import 'package:flutter/material.dart';
import 'package:portfolio_dev/models/project/project_model.dart';
import 'package:portfolio_dev/pages/project/project_view/project_card_details.dart';
import 'package:portfolio_dev/pages/project/project_view/project_widget.dart';
import 'package:portfolio_dev/utils/link_url.dart';
import 'package:portfolio_dev/widgets/animation/animated_fade_in.dart';
import 'package:portfolio_dev/widgets/custom_nav_bar.dart';
import 'package:portfolio_dev/widgets/footer/footer_page.dart';

class ProjectDetails extends StatelessWidget {
  final ProjectModel projectModel;
  final bool isMobile;
  const ProjectDetails({
    super.key,
    required this.projectModel,
    required this.isMobile,
  });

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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    isMobile
                        ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            LazyFadeIn(
                              child: ProjectWidget(projectModel: projectModel),
                            ),
                            LazyFadeIn(
                              child: Padding(
                                padding: const EdgeInsets.all(8),
                                child: Card(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(16),
                                    child: Image.asset(
                                      projectModel.image,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            LazyFadeIn(
                              child: ProjectCardDetails(
                                projectModel: projectModel,
                                icon: Icons.spoke_sharp,
                                title: "The Goal",
                                description: projectModel.descriptionGoal!,
                                image: projectModel.imageGoal,
                              ),
                            ),
                            LazyFadeIn(
                              child: ProjectCardDetails(
                                projectModel: projectModel,
                                icon: Icons.pie_chart_rounded,
                                title: "The Challenge",
                                description: projectModel.descriptionChallenge!,
                                image: projectModel.imageChallenge,
                              ),
                            ),
                            LazyFadeIn(
                              child: ProjectCardDetails(
                                projectModel: projectModel,
                                icon: Icons.stacked_bar_chart_outlined,
                                title: "The Result",
                                description: projectModel.descriptionResult!,
                                image: projectModel.imageResult,
                              ),
                            ),
                          ],
                        )
                        : Padding(
                          padding: const EdgeInsets.only(left: 250, right: 250),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: LazyFadeIn(
                                      child: ProjectWidget(
                                        projectModel: projectModel,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: LazyFadeIn(
                                      child: Card(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                          child: Image.asset(
                                            projectModel.image,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 32),
                              LazyFadeIn(
                                child: ProjectCardDetails(
                                  projectModel: projectModel,
                                  icon: Icons.spoke_sharp,
                                  title: "The Goal",
                                  description: projectModel.descriptionGoal!,
                                  image: projectModel.imageGoal,
                                ),
                              ),
                              LazyFadeIn(
                                child: ProjectCardDetails(
                                  projectModel: projectModel,
                                  icon: Icons.pie_chart_rounded,
                                  title: "The Challenge",
                                  description:
                                      projectModel.descriptionChallenge!,
                                  image: projectModel.imageChallenge,
                                ),
                              ),
                              LazyFadeIn(
                                child: ProjectCardDetails(
                                  projectModel: projectModel,
                                  icon: Icons.stacked_bar_chart_outlined,
                                  title: "The Result",
                                  description: projectModel.descriptionResult!,
                                  image: projectModel.imageResult,
                                ),
                              ),
                            ],
                          ),
                        ),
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
                            () => launchAppUrl(
                              'https://www.facebook.com/nam.my.686795/',
                            ),
                        onLinkedIn:
                            () => launchAppUrl(
                              'https://www.linkedin.com/in/m%E1%BB%B9-b%C3%B9i-023513233/',
                            ),
                        onGithub:
                            () => launchAppUrl('https://github.com/MyRice25'),
                        onCode:
                            () => launchAppUrl(
                              'https://github.com/MyRice25?tab=repositories',
                            ),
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
