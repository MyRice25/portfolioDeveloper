import 'package:flutter/material.dart';
import 'package:portfolio_dev/models/blog/blog_model.dart';
import 'package:portfolio_dev/pages/blog/blog_view.dart';
import 'package:portfolio_dev/pages/blog/blog_view/blog_see_more.dart';
import 'package:portfolio_dev/theme/color_theme.dart';

class BlogCard extends StatelessWidget {
  final BlogModel blogModel;
  final bool isMobile;

  const BlogCard({super.key, required this.blogModel, required this.isMobile});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isMobile ? double.infinity : 300,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.second),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: SizedBox(
                  width: 120,
                  height: 140,
                  child: Image.asset(blogModel.image, fit: BoxFit.cover),
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ShaderMask(
                        shaderCallback:
                            (bounds) => LinearGradient(
                              colors: AppColors.primaryBackground,
                            ).createShader(bounds),
                        blendMode: BlendMode.srcIn,
                        child: Text(
                          blogModel.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        blogModel.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.normal,
                          fontSize: 14,
                          color: Colors.blueGrey,
                        ),
                      ),
                      const SizedBox(height: 4),
                      BlogView(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) => BlogSeeMore(
                                    blogModel: blogModel,
                                    isMobile: isMobile,
                                  ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
