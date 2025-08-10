import 'package:flutter/material.dart';
import 'package:portfolio_dev/pages/contact/contact_form.dart';
import 'package:portfolio_dev/pages/contact/contact_info.dart';
import 'package:portfolio_dev/theme/color_theme.dart';

class ContactPage extends StatelessWidget {
  final bool isMobile;
  const ContactPage({super.key, required this.isMobile});

  Widget _heading(BuildContext context) {
    return Row(
      children: [
        Text(
          'ℂ𝕠𝕟𝕥𝕒𝕔𝕥 𝕄𝕖',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            color: AppColors.second,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(width: 8),
        ShaderMask(
          shaderCallback:
              (bounds) => LinearGradient(
                colors: AppColors.primaryBackground,
              ).createShader(bounds),
          blendMode: BlendMode.srcIn,
          child: Image.asset('assets/images/star.png', width: 24, height: 24),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenIsMobile = MediaQuery.of(context).size.width < 800;
    final bool useMobile = isMobile || screenIsMobile;

    final form = ContactForm(compact: useMobile);

    final info = const ContactInfo();

    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: useMobile ? 24 : 64,
        horizontal: useMobile ? 24 : 300,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _heading(context),
          const SizedBox(height: 8),
          Text(
            'Let’s Collaborate and Begin the work\nLeave a message – I will respond as soon as possible!',
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(color: Colors.white70),
          ),
          const SizedBox(height: 32),
          useMobile
              ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [form, const SizedBox(height: 32), info],
              )
              : Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Form
                  Expanded(flex: 3, child: form),
                  const SizedBox(width: 48),
                  // Info panel
                  Expanded(flex: 2, child: info),
                ],
              ),
        ],
      ),
    );
  }
}
