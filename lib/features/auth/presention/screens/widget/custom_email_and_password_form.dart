import 'package:flutter/material.dart';
import 'package:herafi_app/core/widget/custom_text_form.dart';

class CustomEmailAndPasswordForm extends StatefulWidget {
  const CustomEmailAndPasswordForm({
    super.key,
    required this.emailController,
    required this.passwordController,
    this.enabled = true,
  });

  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool enabled;

  @override
  State<CustomEmailAndPasswordForm> createState() =>
      _CustomEmailAndPasswordFormState();
}

class _CustomEmailAndPasswordFormState
    extends State<CustomEmailAndPasswordForm> {
  bool obscureText = true;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextForm(
          text: 'ادخل البريد الإلكتروني',
          textController: widget.emailController,
          kType: TextInputType.emailAddress,
          enabled: widget.enabled,
          validator: _validateEmail,
        ),
        const SizedBox(height: 12),
        CustomTextForm(
          obscureText: obscureText,
          text: 'ادخل كلمة المرور',
          textController: widget.passwordController,
          kType: TextInputType.visiblePassword,
          enabled: widget.enabled,
          validator: _validatePassword,
          pIcon: Icons.lock,
          sIcon: IconButton(
            tooltip: obscureText ? 'إظهار كلمة المرور' : 'إخفاء كلمة المرور',
            onPressed: widget.enabled
                ? () => setState(() => obscureText = !obscureText)
                : null,
            icon: Icon(
              obscureText ? Icons.visibility : Icons.visibility_off,
            ),
          ),
        ),
      ],
    );
  }

  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty ||
        !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      return 'الرجاء إدخال بريد إلكتروني صحيح';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'الرجاء إدخال كلمة المرور';
    }
    if (value.length < 6) {
      return 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
    }
    return null;
  }
}
