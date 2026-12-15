import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/core/app/model/user_model.dart';
import 'package:herafi_app/core/app/router/hearfi_routes.dart';
import 'package:herafi_app/core/app/theme/app_colors.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';
import 'package:herafi_app/core/app/utils/app_validate.dart';
import 'package:herafi_app/core/constant/data/app_list.dart';
import 'package:herafi_app/core/widget/custom_snakbar_widget.dart';
import 'package:herafi_app/core/widget/custom_text_form.dart';
import 'package:herafi_app/core/widget/cutom_button.dart';
import 'package:herafi_app/features/auth/presention/cubits/email_password_cubit/email_and_password_cubit.dart';
import 'package:herafi_app/features/auth/presention/widget/custom_service_provider_body.dart';
import 'package:herafi_app/features/auth/presention/widget/custom_togle_user_or_provider_button_widget.dart';

class CustomEmailPasswordBody extends StatefulWidget {
  const CustomEmailPasswordBody({super.key, required this.isLoading});
  final bool isLoading;
  @override
  State<CustomEmailPasswordBody> createState() => _CustomGoogleBodyState();
}

class _CustomGoogleBodyState extends State<CustomEmailPasswordBody> {
  late TextEditingController nameController;
  late TextEditingController phoneController;
  late TextEditingController emailController;
  late TextEditingController passwordController;

  bool isLoading = false;
  bool isServiceProvider = true;
  Sector selectedSector = Sector.herafi;
  String? selectCategory;
  final formKey = GlobalKey<FormState>();
  bool obscureText = true;
  @override
  void initState() {
    super.initState();
    isLoading = widget.isLoading;
    nameController = TextEditingController();
    phoneController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        children: [
          CustomTextForm(
            text: 'الاسم بالكامل',
            textController: nameController,
            kType: TextInputType.name,
            enabled: !isLoading,
            validator: (val) {
              return AppValidate.name(val);
            },
          ),
          const SizedBox(height: 10),
          CustomTextForm(
            text: 'رقم الهاتف',
            textController: phoneController,
            kType: TextInputType.phone,
            enabled: !isLoading,
            validator: (val) {
              return AppValidate.phone(val);
            },
          ),
          SizedBox(height: 12),
          AbsorbPointer(
            absorbing: isLoading,
            child: CustomTogleUserOrProviderButtonWidget(
              selectedRole: true,
              onChanged: (isProvider) {
                setState(() => isServiceProvider = isProvider);
              },
            ),
          ),
          const SizedBox(height: 12),
          if (isServiceProvider) ...[
            CustomServiceProviderBody(
              selectedSector: selectedSector,
              onSectorChanged: (val) {
                setState(() {
                  selectedSector = val;
                  selectCategory = null;
                });
              },
              onCategoryChanged: (categ) {
                selectCategory = categ;
              },
            ),
          ],
          const SizedBox(height: 12),
          CustomTextForm(
            text: 'ادخل البريد الالكتروني',
            textController: emailController,
            kType: TextInputType.emailAddress,
            enabled: !isLoading,
            validator: (val) {
              return AppValidate.email(val);
            },
          ),
          const SizedBox(height: 12),
          CustomTextForm(
            text: 'ادخل الباسورد',
            textController: passwordController,
            kType: TextInputType.text,
            enabled: !isLoading,
            obscureText: obscureText,
            validator: (val) {
              return AppValidate.password(val);
            },
            pIcon: Icons.lock,
            sIcon: IconButton(
              tooltip: obscureText ? 'إظهار كلمة المرور' : 'إخفاء كلمة المرور',
              onPressed: () => setState(() => obscureText = !obscureText),

              icon: Icon(obscureText ? Icons.visibility : Icons.visibility_off),
            ),
          ),
          SizedBox(height: 20),
          CustomButton(
            onPressed: () async {
              if (formKey.currentState!.validate()) {
                FocusScope.of(context).unfocus();
                if (isServiceProvider) {
                  final provider = ServiceProviderModel(
                    id: '',
                    name: nameController.text.trim(),
                    phoneNumber: phoneController.text.trim(),
                    createdAt: DateTime.now(),
                    jobTitle: selectCategory != null ? [selectCategory!] : null,
                    role: AppRole.serviceProvider,
                  );
                  await context
                      .read<EmailAndPasswordCubit>()
                      .signUpServiceProvider(
                        provider: provider,
                        email: emailController.text.trim(),
                        password: passwordController.text.trim(),
                      );
                } else {
                  final user = UserModel(
                    createdAt: DateTime.now(),
                    id: '',
                    name: nameController.text.trim(),
                    phone: phoneController.text.trim(),
                    email: emailController.text.trim(),
                  );
                  await context.read<EmailAndPasswordCubit>().signUpUser(
                    user: user,
                    email: emailController.text.trim(),
                    password: passwordController.text.trim(),
                  );
                }
              } else {
                CustomSnackBarWidget.show(context, message: 'املاء كل الحقول');
              }
            },
            text: widget.isLoading ? 'جاري انشاء الحساب' : 'ْانشاء الحساب',
            color: AppColors.goldColor,
            textStyle: HerafiStyles.text16BoldWhite,
          ),
            SizedBox(height: 24,),
           Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('هل لديك حساب؟', style: HerafiStyles.text20Bold),
                      TextButton(
                        onPressed: () {
                          context.push(HerafiRoutes.signIn);
                        },
                        child: Text(
                          'تسجيل الدخول',
                          style: HerafiStyles.text20Bold,
                        ),
                      ),
                    ],
                  ),
        ],
      ),
    );
  }
}
