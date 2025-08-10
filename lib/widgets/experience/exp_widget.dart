import 'package:flutter/material.dart';
import 'package:portfolio_dev/models/exp_model.dart';
import 'package:portfolio_dev/theme/color_theme.dart';
import 'package:portfolio_dev/widgets/experience/exp_card.dart';

class ExperienceSection extends StatelessWidget {
  ExperienceSection({super.key});

  final List<ExperienceModel> experienceList = [
    ExperienceModel(
      year: '06/2024 – 08/2024',
      title: 'Intern Mobile Developer',
      tags: ['Flutter', 'Dart'],
      detail: '''
- Design and develop user-friendly, easy-to-use interfaces.
- Develop key features such as adding, editing, deleting data; using widgets, managing state and navigating within the application.
- Master Firebase integration, push notifications, data processing and API connections.
- Debug and handle errors in code effectively.
- Use Dart language to develop mobile and web applications with Flutter''',
    ),
    ExperienceModel(
      year: '10/2022 – 12/2023',
      title: 'Intern/Fresher Android Developer',
      tags: ['Java', 'Kotlin', 'Android'],
      detail: '''
- Spearheaded user interface design, ensuring intuitive and engaging app experiences.
- Developed core features (add, edit, delete) using XML layouts, Retrofit, and RxJava.
- Debugged and resolved issues to optimize performance and stability
- Proficient in Java and Kotlin for building reliable Android applications.
''',
    ),
    ExperienceModel(
      year: '06/2022 – 08/2022',
      title: 'Intern Mobile Developer',
      tags: ['React Native', 'HTML', 'CSS', 'JavaCript'],
      detail: '''
- Developed UI and implemented features such as add, delete, edit, image handling, user authentication, and account creation.
- Debugged and resolved application issues to ensure smooth performance.
- Use HTML, CSS, JavaScript, and React Native in cross-platform development.
''',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: isMobile ? 24 : 32,
        horizontal: isMobile ? 24 : 300,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                '𝔼𝕩𝕡𝕖𝕣𝕚𝕖𝕟𝕔𝕖',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: AppColors.second,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: isMobile ? TextAlign.center : TextAlign.center,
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
          const SizedBox(height: 16),
          isMobile
              ? Column(
                children: List.generate(
                  experienceList.length,
                  (index) => ExperienceCard(
                    experience: experienceList[index],
                    isMobile: isMobile,
                  ),
                ),
              )
              : Wrap(
                spacing: 8,
                runSpacing: 8,
                children: List.generate(
                  experienceList.length,
                  (index) => SizedBox(
                    width: 300,
                    height: 250,
                    child: ExperienceCard(
                      experience: experienceList[index],
                      isMobile: false,
                    ),
                  ),
                ),
              ),
        ],
      ),
    );
  }
}
