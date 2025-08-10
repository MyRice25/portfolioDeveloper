import 'package:flutter/material.dart';
import 'package:portfolio_dev/models/project/project_model.dart';
import 'package:portfolio_dev/theme/color_theme.dart';
import 'package:portfolio_dev/widgets/dowload_cv_and_github/download_github.dart';

class ProjectWidget extends StatelessWidget {
  final ProjectModel projectModel;
  const ProjectWidget({super.key, required this.projectModel});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.all(16),
          child: ShaderMask(
            shaderCallback:
                (bounds) => LinearGradient(
                  colors: AppColors.primaryBackground,
                ).createShader(bounds),
            blendMode: BlendMode.srcIn,
            child: Text(
              projectModel.title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 24,
                color: Colors.white,
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Text(projectModel.titleDescription),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 16, top: 16),
          child: DownloadGithub(githubLink: projectModel.githubUrl!),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 16, top: 16),
          child: Text(
            "Service Provided",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.second,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 16, top: 8),
          child: Text(
            projectModel.service,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.normal,
              color: Colors.blueGrey,
            ),
          ),
        ),
      ],
    );
  }
}
