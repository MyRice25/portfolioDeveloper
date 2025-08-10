import 'package:flutter/material.dart';
import 'package:portfolio_dev/theme/color_theme.dart';

class EmailPillField extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final String hintText;
  final Color fillColor;
  final Color hintColor;
  final String? errorText;
  final ValueChanged<String>? onSubmitted;

  const EmailPillField({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.hintText,
    required this.fillColor,
    required this.hintColor,
    required this.errorText,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(8);
    return TextField(
      controller: controller,
      focusNode: focusNode,
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.done,
      onSubmitted: onSubmitted,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 14,
        ),
        hintText: hintText,
        hintStyle: TextStyle(color: hintColor),
        filled: true,
        fillColor: fillColor,
        enabledBorder: OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: Colors.white),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: radius,
          borderSide: const BorderSide(color: Colors.white, width: 2),
        ),
        errorText: errorText,
        errorStyle: const TextStyle(fontSize: 12, color: AppColors.second),
        errorMaxLines: 1,
      ),
    );
  }
}
