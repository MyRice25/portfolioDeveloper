import 'package:flutter/material.dart';
import 'package:portfolio_dev/models/exp_model.dart';
import 'package:portfolio_dev/theme/color_theme.dart';
import 'package:portfolio_dev/widgets/animation/animated_show.dart';
import 'package:portfolio_dev/widgets/experience/exp_btn_detail.dart';

class ExperienceCard extends StatefulWidget {
  final ExperienceModel experience;
  final bool isMobile;

  const ExperienceCard({
    super.key,
    required this.experience,
    required this.isMobile,
  });

  @override
  State<ExperienceCard> createState() => _ExperienceCardState();
}

class _ExperienceCardState extends State<ExperienceCard> {
  bool isTapped = false;

  void _toggleDetail() {
    setState(() => isTapped = !isTapped);
  }

  @override
  Widget build(BuildContext context) {
    final card = GestureDetector(
      onTap: _toggleDetail,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.second.withOpacity(0.08),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white38),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          children: [
            Text(
              widget.experience.year,
              style: const TextStyle(color: Colors.white60),
            ),
            const SizedBox(height: 8),
            Text(
              widget.experience.title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: widget.isMobile ? 0 : 8,
              children:
                  widget.experience.tags
                      .map(
                        (tag) => Chip(
                          label: Text(tag),
                          backgroundColor: AppColors.second.withOpacity(0.05),
                          labelStyle: const TextStyle(color: AppColors.second),
                        ),
                      )
                      .toList(),
            ),
            if (!widget.isMobile) const Spacer(),
            if (widget.isMobile) const SizedBox(height: 8),
            HoverTextButton(
              onPressed: _toggleDetail,
              isMobile: widget.isMobile,
            ),
          ],
        ),
      ),
    );

    final overlay = Positioned.fill(
      child: AnimatedShowOverlay(
        show: isTapped,
        child: AnimatedOpacity(
          opacity: isTapped ? 1 : 0,
          duration: const Duration(milliseconds: 500),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.9),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.second),
            ),
            child: Stack(
              children: [
                Positioned.fill(
                  child: Padding(
                    padding: EdgeInsets.only(top: 24, left: 24, right: 32),
                    child: SingleChildScrollView(
                      child: Text(
                        widget.experience.detail,
                        style: TextStyle(color: Colors.white70),
                      ),
                    ),
                  ),
                ),
                // Nút Close
                Positioned(
                  top: 8,
                  right: 8,
                  child: IconButton(
                    icon: const Icon(
                      Icons.close_rounded,
                      color: AppColors.second,
                    ),
                    onPressed: _toggleDetail,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    return Container(
      margin: const EdgeInsets.all(8),
      child: Stack(children: [card, overlay]),
    );
  }
}
