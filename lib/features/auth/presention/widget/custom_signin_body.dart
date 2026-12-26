import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:elbalad_app/core/router/app_routes.dart';
import 'package:elbalad_app/core/app/theme/app_colors.dart';
import 'package:elbalad_app/core/app/theme/app_style.dart';
import 'package:elbalad_app/core/app/utils/app_validate.dart';
import 'package:elbalad_app/core/app/constant/assets/app_image.dart';
import 'package:elbalad_app/core/widget/custom_text_form.dart';
import 'package:elbalad_app/core/widget/cutom_button.dart';
import 'package:elbalad_app/features/auth/presention/cubits/email_password_cubit/email_and_password_cubit.dart';
import 'package:elbalad_app/features/auth/presention/cubits/google_cubit/google_cubit.dart';
import 'package:elbalad_app/features/home/presention/widget/custom_back_button.dart';

class CustomSignInBody extends StatefulWidget {
  const CustomSignInBody({
    super.key,
    required this.isgoogleLoading,
    required this.isEmailLoading,
  });
  final bool isgoogleLoading;
  final bool isEmailLoading;
  @override
  State<CustomSignInBody> createState() => _CustomSignInBodyState();
}

class _CustomSignInBodyState extends State<CustomSignInBody> {
  late TextEditingController emailController;
  late TextEditingController passwordController;
  bool obscureText = true;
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
      appBar: AppBar(
        title: const Text('تسجيل الدخول'),
        leading: CustomBackButton(),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 16),
            child: Card(
              margin: const EdgeInsets.all(12),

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
                      style: AppStyles.text16Bold,
                    ),
                    const SizedBox(height: 8),
                    CustomTextForm(
                      pIcon: Icons.email_outlined,
                      text: 'ادخل البريد الالكتروني',
                      textController: emailController,
                      kType: TextInputType.emailAddress,
                      enabled: !widget.isEmailLoading,
                      validator: (val) {
                        return AppValidate.email(val);
                      },
                    ),
                    const SizedBox(height: 12),
                    CustomTextForm(
                      text: 'ادخل الباسورد',
                      textController: passwordController,
                      kType: TextInputType.text,
                      enabled: !widget.isEmailLoading,
                      obscureText: obscureText,
                      validator: (val) {
                        return AppValidate.password(val);
                      },
                      pIcon: Icons.lock,
                      sIcon: IconButton(
                        tooltip: obscureText
                            ? 'إظهار كلمة المرور'
                            : 'إخفاء كلمة المرور',
                        onPressed: () =>
                            setState(() => obscureText = !obscureText),

                        icon: Icon(
                          obscureText ? Icons.visibility : Icons.visibility_off,
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    CustomButton(
                      isLoading: widget.isEmailLoading,
                      onPressed: widget.isgoogleLoading
                          ? null
                          : () => context.read<EmailAndPasswordCubit>().login(
                              email: emailController.text.trim(),
                              password: passwordController.text.trim(),
                            ),
                      text: widget.isEmailLoading
                          ? 'جاري تسجيل الدخول'
                          : 'تسجيل الدخول',
                      color: AppColors.secondaryColor,
                      textStyle: AppStyles.text16BoldWhite,
                    ),

                    // ...
                    Row(
                      children: [
                        Expanded(child: Divider(height: 60)),
                        Text("أو", style: AppStyles.text18Bold),
                        Expanded(child: Divider()),
                      ],
                    ),
                    CustomButton(
                      isLoading: widget.isgoogleLoading,
                      onPressed: widget.isEmailLoading
                          ? null
                          : () => context.read<GoogleCubit>().login(),
                      text: 'المتابعة بجوجل',
                      color: AppColors.primaryColor,
                      textStyle: AppStyles.text16BoldWhite,
                      buttonIcon: Image.asset(AppImage.google, height: 24),
                    ),

                    SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'هل ليس لديك حساب؟',
                          style: AppStyles.text20Regular,
                        ),
                        TextButton(
                          onPressed: () {
                            context.push(AppRoutes.signUp);
                          },
                          child: Text(
                            ' ءانشاء حساب',
                            style: AppStyles.text20BoldGold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
