import 'package:flutter/material.dart';
import 'package:herafi_app/core/app/theme/app_colors.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';
import 'package:herafi_app/core/app/utils/app_validate.dart';
import 'package:herafi_app/core/constant/assets/app_image.dart';
import 'package:herafi_app/core/widget/custom_text_form.dart';
import 'package:herafi_app/features/auth/presention/widget/custom_email_password_body.dart';
import 'package:herafi_app/features/auth/presention/widget/custom_google_body.dart';
import 'package:herafi_app/features/auth/presention/widget/custom_togle_button_widget.dart';

class CustomSignInBody extends StatefulWidget {
  const CustomSignInBody({super.key, required this.isLoading});
  final bool isLoading;
  @override
  State<CustomSignInBody> createState() => _CustomSignInBodyState();
}

class _CustomSignInBodyState extends State<CustomSignInBody> {
 late TextEditingController emailController;
  late TextEditingController passwordController;
  bool obscureText =true;
  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkOnSurface,
      appBar: AppBar(title: const Text('تسجيل الدخول')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 16),
          child: Column(
            children: [
              SizedBox(height: 24),

              Card(
                margin: const EdgeInsets.all(12),
                color: AppColors.background,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 24,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 8),
                      Text(
                        'اختر طريقة تسجيل الدخول',
                        style: HerafiStyles.text16Bold,
                      ),
                      const SizedBox(height: 8),
                      CustomTextForm(
            text: 'ادخل البريد الالكتروني',
            textController: emailController,
            kType: TextInputType.emailAddress,
            enabled: !widget.isLoading,
            validator: (val) {
              return AppValidate.email(val);
            },
          ),
          const SizedBox(height: 12),
          CustomTextForm(
            text: 'ادخل الباسورد',
            textController: passwordController,
            kType: TextInputType.text,
            enabled: !widget.isLoading,
            obscureText: obscureText,
            validator: (val) {
              return AppValidate.password(val);
 } ,
            pIcon: Icons.lock,
            sIcon: IconButton(
              tooltip: obscureText ? 'إظهار كلمة المرور' : 'إخفاء كلمة المرور',
              onPressed: () => setState(() => obscureText = !obscureText),

              icon: Icon(obscureText ? Icons.visibility : Icons.visibility_off),
            ),
            
                    )  ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
