import 'package:flutter/material.dart';
import 'package:portfolio_dev/pages/about_page.dart';
import 'package:portfolio_dev/pages/blog/blog_page.dart';
import 'package:portfolio_dev/pages/contact/contact_page.dart';
import 'package:portfolio_dev/utils/link_url.dart';
import 'package:portfolio_dev/widgets/footer/footer_page.dart';
import 'package:portfolio_dev/pages/project/project_page.dart';
import 'package:portfolio_dev/widgets/animation/animated_fade_in.dart';
import 'package:portfolio_dev/widgets/custom_nav_bar.dart';
import 'package:portfolio_dev/widgets/experience/exp_widget.dart';
import 'package:portfolio_dev/widgets/home/icon_language.dart';
import 'package:portfolio_dev/widgets/home/left_content.dart';
import 'package:portfolio_dev/widgets/home/scroll_banner.dart';
import 'package:portfolio_dev/widgets/my_service/service_banner.dart';
import 'package:portfolio_dev/widgets/my_service/service_banner_right.dart';
import 'package:portfolio_dev/widgets/my_service/service_widget.dart';

class HomePage extends StatefulWidget {
  final String? initialSection;

  const HomePage({super.key, this.initialSection});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final homeKey = GlobalKey();
  final projectKey = GlobalKey();
  final blogKey = GlobalKey();
  final contactKey = GlobalKey();

  final scrollController = ScrollController();

  void scrollTo(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
    );
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments;

    if (args != null && args is String) {
      Future.delayed(Duration.zero, () {
        switch (args) {
          case 'project':
            scrollTo(projectKey);
            break;
          case 'blog':
            scrollTo(blogKey);
            break;
          case 'contact':
            scrollTo(contactKey);
            break;
          default:
            scrollTo(homeKey);
        }
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void scrollToHome() {
    Scrollable.ensureVisible(
      homeKey.currentContext!,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  void scrollToProject() {
    Scrollable.ensureVisible(
      projectKey.currentContext!,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  void scrollToBlog() {
    Scrollable.ensureVisible(
      blogKey.currentContext!,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  void scrollToContact() {
    Scrollable.ensureVisible(
      contactKey.currentContext!,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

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
                controller: scrollController,
                child: Column(
                  key: homeKey,
                  children: [
                    SizedBox(height: isMobile ? 8 : 16),
                    isMobile
                        ? Column(
                          // Mobile
                          children: [
                            LazyFadeIn(child: LeftContent(isMobile: isMobile)),
                            const SizedBox(height: 24),
                            const LazyFadeIn(child: ScrollingBanner()),
                            const SizedBox(height: 8),
                            LazyFadeIn(
                              child: IconLanguage(animation: _controller),
                            ),
                          ],
                        )
                        : Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  flex: 4,
                                  child: LazyFadeIn(
                                    child: LeftContent(isMobile: isMobile),
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: LazyFadeIn(
                                    child: IconLanguage(animation: _controller),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            const LazyFadeIn(child: ScrollingBanner()),
                          ],
                        ),
                    const LazyFadeIn(child: AboutMeSection()),
                    LazyFadeIn(child: ExperienceSection()),
                    LazyFadeIn(
                      child: MyServicesSection(
                        isMobile: isMobile,
                        onContactTap: () => scrollTo(contactKey),
                      ),
                    ),
                    const LazyFadeIn(child: ServiceBanner()),
                    const SizedBox(height: 16),
                    const LazyFadeIn(child: ServiceBannerRight()),
                    const SizedBox(height: 32),
                    Container(
                      key: projectKey,
                      child: LazyFadeIn(
                        child: ProjectPage(
                          isMobile: isMobile,
                          onContactTap: () => scrollTo(contactKey),
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                    LazyFadeIn(
                      key: blogKey,
                      child: BlogPage(isMobile: isMobile),
                    ),
                    const SizedBox(height: 32),
                    LazyFadeIn(
                      key: contactKey,
                      child: ContactPage(isMobile: isMobile),
                    ),
                    LazyFadeIn(
                      child: AppFooter(
                        isMobile: isMobile,
                        onHome: () => scrollTo(homeKey),
                        onProjects: () => scrollTo(projectKey),
                        onBlog: () => scrollTo(blogKey),
                        onContact: () => scrollTo(contactKey),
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
              onHomeTap: scrollToHome,
              onProjectTap: scrollToProject,
              onBlogTap: scrollToBlog,
              onContactTap: scrollToContact,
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
