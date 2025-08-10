import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:portfolio_dev/models/blog/blog_model.dart';
import 'package:portfolio_dev/theme/color_theme.dart';
import 'package:portfolio_dev/utils/link_url.dart';
import 'package:portfolio_dev/widgets/animation/animated_fade_in.dart';
import 'package:portfolio_dev/widgets/custom_nav_bar.dart';
import 'package:portfolio_dev/widgets/footer/footer_page.dart';

class BlogSeeMore extends StatelessWidget {
  final BlogModel blogModel;
  final bool isMobile;
  const BlogSeeMore({
    super.key,
    required this.blogModel,
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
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
                child: Padding(
                  padding:
                      isMobile
                          ? const EdgeInsets.all(0.0)
                          : const EdgeInsets.only(left: 300, right: 300),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Padding(
                                padding: EdgeInsets.only(left: 16, right: 8),
                                child: Icon(
                                  Icons.calendar_month_outlined,
                                  color: AppColors.second,
                                ),
                              ),
                              Text(
                                DateFormat(
                                  'dd MMM yyyy, HH:mm',
                                ).format(blogModel.dateTime!),
                              ),
                            ],
                          ),
                          SizedBox(height: 16),
                          Padding(
                            padding: EdgeInsets.only(left: 16),
                            child: Text(
                              blogModel.title,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 28,
                              ),
                            ),
                          ),
                          SizedBox(height: 16),
                          Padding(
                            padding: EdgeInsets.only(left: 16),
                            child: Text(
                              blogModel.description,
                              style: TextStyle(
                                fontWeight: FontWeight.normal,
                                color: Colors.blueGrey,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          LazyFadeIn(
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  left: 8,
                                  right: 8,
                                  top: 16,
                                  bottom: 16,
                                ),
                                child: Card(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(16),
                                    child: Image.asset(
                                      blogModel.image,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: 16),
                            child: Text(
                              blogModel.bodyDescription,
                              style: TextStyle(
                                fontWeight: FontWeight.normal,
                                color: Colors.blueGrey,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          SizedBox(height: 16),
                          Padding(
                            padding: EdgeInsets.only(left: 16),
                            child: Text(
                              blogModel.textBold1,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ),
                          SizedBox(height: 16),
                          Padding(
                            padding: EdgeInsets.only(left: 16),
                            child: Text(
                              blogModel.text1,
                              style: TextStyle(
                                fontWeight: FontWeight.normal,
                                color: Colors.blueGrey,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          SizedBox(height: 16),
                          Padding(
                            padding: EdgeInsets.only(left: 16),
                            child: Text(
                              blogModel.textBold2,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ),
                          SizedBox(height: 16),
                          Padding(
                            padding: EdgeInsets.only(left: 16),
                            child: Text(
                              blogModel.text2,
                              style: TextStyle(
                                fontWeight: FontWeight.normal,
                                color: Colors.blueGrey,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          SizedBox(height: 16),
                          Padding(
                            padding: EdgeInsets.only(left: 16),
                            child: Text(
                              blogModel.textBold3,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ),
                          SizedBox(height: 16),
                          Padding(
                            padding: EdgeInsets.only(left: 16),
                            child: Text(
                              blogModel.text3,
                              style: TextStyle(
                                fontWeight: FontWeight.normal,
                                color: Colors.blueGrey,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          SizedBox(height: 16),
                        ],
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
