import 'package:flutter/material.dart';
import 'package:portfolio_dev/models/project/project_model.dart';
import 'package:portfolio_dev/pages/project/project_view/project_details.dart';
import 'package:portfolio_dev/pages/project/project_btn_view.dart';
import 'package:portfolio_dev/theme/color_theme.dart';

class ProjectCard extends StatelessWidget {
  final ProjectModel projectModel;
  final bool isMobile;

  const ProjectCard({
    super.key,
    required this.projectModel,
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isMobile ? double.infinity : 300,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.second),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ShaderMask(
                shaderCallback:
                    (bounds) => LinearGradient(
                      colors: AppColors.primaryBackground,
                    ).createShader(bounds),
                blendMode: BlendMode.srcIn,
                child: Text(
                  projectModel.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
              ),
              ProjectBtnView(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder:
                          (context) => ProjectDetails(
                            projectModel: projectModel,
                            isMobile: isMobile,
                          ),
                    ),
                  );
                },
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: SizedBox(
                height: 250,
                width: double.infinity,
                child: Image.asset(projectModel.image, fit: BoxFit.fill),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
