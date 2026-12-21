import 'package:flutter/material.dart';
import 'package:herafi_app/core/app/theme/app_colors.dart';
import 'package:herafi_app/core/app/theme/app_style.dart';
import 'package:herafi_app/features/auth/presention/widget/custom_email_password_body.dart';
import 'package:herafi_app/features/auth/presention/widget/custom_google_body.dart';
import 'package:herafi_app/features/auth/presention/widget/custom_togle_button_widget.dart';
import 'package:herafi_app/features/home/presention/widget/custom_back_button.dart';

class CustomSignUpBody extends StatefulWidget {
  const CustomSignUpBody({super.key, required this.isLoading});
  final bool isLoading;
  @override
  State<CustomSignUpBody> createState() => _CustomSignUpBodyState();
}

class _CustomSignUpBodyState extends State<CustomSignUpBody> {
  bool isGoogleSignUp = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkOnSurface,
      appBar: AppBar(
        title: const Text('إنشاء الحساب'),
        leading: CustomBackButton(),
      ),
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
                        'اختر طريقة إنشاء الحساب',
                        style: AppStyles.text16Bold,
                      ),
                      const SizedBox(height: 8),
                      AbsorbPointer(
                        absorbing: widget.isLoading,
                        child: CustomTogleButtonWidget(
                          onChanged: (isGoogle) {
                            setState(() => isGoogleSignUp = isGoogle);
                          },
                        ),
                      ),
                      const SizedBox(height: 20),

                      if (isGoogleSignUp) ...[
                        CustomGoogleBody(isLoading: widget.isLoading),
                      ] else ...[
                        CustomEmailPasswordBody(isLoading: widget.isLoading),
                      ],
                    ],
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
