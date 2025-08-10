import 'package:flutter/material.dart';
import 'package:portfolio_dev/models/contact/contact_email_service.dart';
import 'package:portfolio_dev/theme/color_theme.dart';

typedef ContactSubmit =
    Future<void> Function({
      required String name,
      required String email,
      required String phone,
      required String message,
    });

class ContactForm extends StatefulWidget {
  final bool compact;

  const ContactForm({super.key, this.compact = false});

  @override
  State<ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<ContactForm> {
  final _formKey = GlobalKey<FormState>();

  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _msg = TextEditingController();

  bool _submitting = false;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    _msg.dispose();
    super.dispose();
  }

  String? _validateRequired(String? v, String label) {
    if (v == null || v.trim().isEmpty) return '$label must not be empty';
    return null;
  }

  String? _validateEmail(String? v) {
    final base = _validateRequired(v, 'Email');
    if (base != null) return base;
    final re = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!re.hasMatch(v!.trim())) return 'Invalid email';
    return null;
  }

  Future<void> _handleSubmit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _submitting = true);
    try {
      await ContactService.sendEmail(
        name: _name.text.trim(),
        email: _email.text.trim(),
        phone: _phone.text.trim(),
        message: _msg.text.trim(),
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Email sent successfully!')),
        );
        _formKey.currentState!.reset();
        _name.clear();
        _email.clear();
        _phone.clear();
        _msg.clear();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to send email: $e')));
      }
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  InputDecoration _dec(String label, {int lines = 1}) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.white70),
      filled: true,
      fillColor: Colors.white.withOpacity(0.05),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.white24),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.second),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.redAccent),
      ),
      contentPadding: EdgeInsets.symmetric(
        horizontal: 16,
        vertical: widget.compact ? 12 : (lines > 1 ? 16 : 14),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final gap = widget.compact ? 12.0 : 16.0;

    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            controller: _name,
            validator: (v) => _validateRequired(v, 'Name'),
            style: const TextStyle(color: Colors.white),
            decoration: _dec('Your Name'),
          ),
          SizedBox(height: gap),
          TextFormField(
            controller: _email,
            validator: _validateEmail,
            keyboardType: TextInputType.emailAddress,
            style: const TextStyle(color: Colors.white),
            decoration: _dec('Email'),
          ),
          SizedBox(height: gap),
          TextFormField(
            controller: _phone,
            keyboardType: TextInputType.phone,
            style: const TextStyle(color: Colors.white),
            decoration: _dec('Phone number'),
          ),
          SizedBox(height: gap),
          TextFormField(
            controller: _msg,
            validator: (v) => _validateRequired(v, 'Your Message'),
            maxLines: 5,
            style: const TextStyle(color: Colors.white),
            decoration: _dec('Message', lines: 5),
          ),
          SizedBox(height: gap * 1.5),
          _submitting
              ? const CircularProgressIndicator(color: AppColors.second)
              : _SubmitButton(
                onPressed: _handleSubmit,
                compact: widget.compact,
              ),
        ],
      ),
    );
  }
}

class _SubmitButton extends StatefulWidget {
  final VoidCallback onPressed;
  final bool compact;
  const _SubmitButton({required this.onPressed, required this.compact});

  @override
  State<_SubmitButton> createState() => _SubmitButtonState();
}

class _SubmitButtonState extends State<_SubmitButton> {
  bool _hover = false;
  @override
  Widget build(BuildContext context) {
    final padH = widget.compact ? 24.0 : 40.0;
    final padV = widget.compact ? 12.0 : 16.0;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: EdgeInsets.symmetric(horizontal: padH, vertical: padV),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors:
                  _hover
                      ? AppColors.primaryBackground
                      : AppColors.primaryBackground,
            ),
            borderRadius: BorderRadius.circular(12),
            boxShadow:
                _hover
                    ? [
                      BoxShadow(
                        color: AppColors.second.withOpacity(0.5),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ]
                    : null,
          ),
          child: const Text(
            '𝘚𝘦𝘯𝘥 𝘔𝘦𝘴𝘴𝘢𝘨𝘦',
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
