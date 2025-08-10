import 'package:flutter/material.dart';
import 'package:portfolio_dev/db/splite_helper.dart';
import 'package:portfolio_dev/pages/blog/blog_page.dart';
import 'package:portfolio_dev/pages/contact/contact_page.dart';
import 'package:portfolio_dev/pages/home_page.dart';
import 'package:portfolio_dev/pages/project/project_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ContactDbHybrid.instance.init();
  runApp(const MyPortfolioApp());
}

class MyPortfolioApp extends StatelessWidget {
  const MyPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portfolio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF121212),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/project': (context) {
          final isMobile = MediaQuery.of(context).size.width < 800;
          return ProjectPage(isMobile: isMobile);
        },
        '/blog': (context) {
          final isMobile = MediaQuery.of(context).size.width < 800;
          return BlogPage(isMobile: isMobile);
        },
        '/contact': (context) {
          final isMobile = MediaQuery.of(context).size.width < 800;
          return ContactPage(isMobile: isMobile);
        },
      },
    );
  }
}
