import 'package:flutter/material.dart';
import 'package:portfolio_dev/models/blog/blog_btn.dart';
import 'package:portfolio_dev/models/blog/blog_pill_field.dart';

class NotifySignupField extends StatefulWidget {
  final ValueChanged<String>? onSubmit;
  final String hintText;
  final Color inputColor;
  final Color hintColor;

  const NotifySignupField({
    super.key,
    this.onSubmit,
    this.hintText = 'Your Email',
    this.inputColor = Colors.transparent,
    this.hintColor = Colors.white38,
  });

  @override
  State<NotifySignupField> createState() => _NotifySignupFieldState();
}

class _NotifySignupFieldState extends State<NotifySignupField> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();
  String? _errorText;

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  bool _isValidEmail(String v) {
    final re = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    return re.hasMatch(v.trim());
  }

  void _submit() {
    final email = _controller.text.trim();
    if (!_isValidEmail(email)) {
      setState(() => _errorText = 'Invalid email');
      return;
    }
    setState(() => _errorText = null);
    widget.onSubmit?.call(email);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Registered: $email')));
    _controller.clear();
    _focusNode.unfocus();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;

    final email = EmailPillField(
      controller: _controller,
      focusNode: _focusNode,
      hintText: widget.hintText,
      fillColor: widget.inputColor,
      hintColor: widget.hintColor,
      errorText: _errorText,
      onSubmitted: (_) => _submit(),
    );

    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 250, child: email),
          const SizedBox(height: 16),
          NotifyPillButton(onPressed: _submit),
        ],
      );
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(width: 250, child: email),
        const SizedBox(width: 16),
        NotifyPillButton(onPressed: _submit),
      ],
    );
  }
}
