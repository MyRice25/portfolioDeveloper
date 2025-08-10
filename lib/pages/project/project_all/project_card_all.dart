import 'package:flutter/material.dart';
import 'package:portfolio_dev/models/project/project_model.dart';
import 'package:portfolio_dev/pages/project/project_view/project_details.dart';
import 'package:portfolio_dev/pages/project/project_btn_view.dart';
import 'package:portfolio_dev/theme/color_theme.dart';
import 'package:intl/intl.dart';

class ProjectCardAll extends StatelessWidget {
  final ProjectModel projectModel;

  final bool isMobile;
  const ProjectCardAll({
    super.key,
    required this.projectModel,
    
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 800),
        child: Container(
          width: isMobile ? double.infinity : 800,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.08),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.second),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SizedBox(
                  height: 88,
                  width: 88,
                  child: Image.asset(projectModel.image, fit: BoxFit.fill),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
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
                        projectModel.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Text(
                          "Date start: ",
                          style: TextStyle(
                            fontWeight: FontWeight.normal,
                            fontSize: 14,
                            color: Colors.blueGrey,
                          ),
                        ),
                        Text(
                          projectModel.timeDate != null
                              ? DateFormat(
                                'MM/yyyy',
                              ).format(projectModel.timeDate!)
                              : 'No date',
                          style: const TextStyle(
                            fontWeight: FontWeight.normal,
                            fontSize: 14,
                            color: Colors.blueGrey,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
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
        ),
      ),
    );
  }
}
