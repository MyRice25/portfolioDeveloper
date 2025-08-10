import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:portfolio_dev/theme/color_theme.dart';
import 'package:portfolio_dev/widgets/nav_bar/desktop_nav.dart';
import 'package:portfolio_dev/widgets/nav_bar/mobile_nav.dart';
import 'package:portfolio_dev/widgets/nav_bar/text_item_nav_bar.dart';

class CustomNavbar extends StatefulWidget {
  final VoidCallback? onHomeTap;
  final VoidCallback? onProjectTap;
  final VoidCallback? onBlogTap;
  final VoidCallback? onContactTap;
  //Social
  final VoidCallback? onInstagram;
  final VoidCallback? onLinkedIn;
  final VoidCallback? onGithub;
  const CustomNavbar({
    super.key,
    this.onProjectTap,
    this.onBlogTap,
    this.onHomeTap,
    this.onContactTap,
    this.onInstagram,
    this.onLinkedIn,
    this.onGithub,
  });

  @override
  State<CustomNavbar> createState() => _CustomNavbarState();
}

class _CustomNavbarState extends State<CustomNavbar> {
  bool isMenuOpen = false;
  double _opacity = 0.0;

  void toggleMenu() {
    if (!isMenuOpen) {
      setState(() {
        isMenuOpen = true;
        _opacity = 0.0;
      });
      Future.delayed(const Duration(milliseconds: 10), () {
        if (mounted) {
          setState(() => _opacity = 1.0);
        }
      });
    } else {
      setState(() => _opacity = 0.0);
      Future.delayed(const Duration(milliseconds: 300), () {
        if (mounted) {
          setState(() => isMenuOpen = false);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isDesktop = constraints.maxWidth >= 800;
        return Stack(
          children: [
            // Navbar
            Align(
              alignment: Alignment.topCenter,
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.only(
                  top: isDesktop ? 8 : 24,
                  right: isDesktop ? 0 : 24,
                  left: isDesktop ? 0 : 24,
                  bottom: isDesktop ? 8 : 0,
                ),
                decoration: BoxDecoration(color: Colors.transparent),
                child:
                    isDesktop
                        ? buildDesktopNav(
                          onHomeTap: widget.onHomeTap,
                          onProjectTap: widget.onProjectTap,
                          onBlogTap: widget.onBlogTap,
                          onContactTap: widget.onContactTap,
                        )
                        : buildMobileNav(
                          toggleMenu: toggleMenu,
                          onHomeTap: widget.onHomeTap,
                        ),
              ),
            ),
            // Popup Menu
            if (!isDesktop && isMenuOpen)
              Padding(
                padding: EdgeInsets.zero,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 300),
                  opacity: _opacity,
                  curve: Curves.easeInOut,
                  child: Material(
                    color: Colors.black,
                    child: SafeArea(
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          return SingleChildScrollView(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            child: IntrinsicHeight(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  const SizedBox(height: 16),
                                  // Header
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      IconButton(
                                        onPressed: toggleMenu,
                                        icon: ShaderMask(
                                          shaderCallback: (bounds) {
                                            return LinearGradient(
                                              colors:
                                                  AppColors.primaryBackground,
                                            ).createShader(bounds);
                                          },
                                          child: const Icon(
                                            Icons.close_rounded,
                                            size: 24,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                  TextItemNavBar(
                                    title: "Home",
                                    center: true,
                                    onTap: () {
                                      widget.onHomeTap?.call();
                                      toggleMenu();
                                    },
                                  ),
                                  const SizedBox(height: 16),
                                  TextItemNavBar(
                                    title: "Project",
                                    center: true,
                                    onTap: () {
                                      widget.onProjectTap?.call();
                                      toggleMenu();
                                    },
                                  ),
                                  const SizedBox(height: 16),
                                  TextItemNavBar(
                                    title: "Blog",
                                    center: true,
                                    onTap: () {
                                      widget.onBlogTap?.call();
                                      toggleMenu();
                                    },
                                  ),
                                  const SizedBox(height: 16),
                                  TextItemNavBar(
                                    title: "Contact",
                                    center: true,
                                    onTap: () {
                                      widget.onContactTap?.call();
                                      toggleMenu();
                                    },
                                  ),
                                  const SizedBox(height: 32),
                                  // Social Icons
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      GestureDetector(
                                        onTap: widget.onLinkedIn,
                                        child: const FaIcon(
                                          FontAwesomeIcons.linkedin,
                                          color: AppColors.second,
                                        ),
                                      ),
                                      const SizedBox(width: 24),
                                      GestureDetector(
                                        onTap: widget.onGithub,
                                        child: const FaIcon(
                                          FontAwesomeIcons.github,
                                          color: AppColors.second,
                                        ),
                                      ),
                                      const SizedBox(width: 24),
                                      GestureDetector(
                                        onTap: widget.onInstagram,
                                        child: const FaIcon(
                                          FontAwesomeIcons.instagram,
                                          color: AppColors.second,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 64),
                                  Center(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        gradient: AppColors.primaryGradient,
                                        borderRadius: BorderRadius.circular(40),
                                      ),
                                      child: ElevatedButton(
                                        onPressed: () {
                                          widget.onContactTap?.call();
                                          toggleMenu();
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.transparent,
                                          shadowColor: Colors.transparent,
                                          foregroundColor: Colors.black,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              40,
                                            ),
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 24,
                                            vertical: 16,
                                          ),
                                        ),
                                        child: const Text(
                                          "𝙃𝙞𝙧𝙚 𝙈𝙚!",
                                          style: TextStyle(fontSize: 14),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 32),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
