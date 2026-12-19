import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:herafi_app/core/router/app_routes.dart';
import 'package:herafi_app/core/app/theme/app_colors.dart';
import 'package:herafi_app/core/app/theme/app_style.dart';
import 'package:herafi_app/core/widget/cutom_button.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.darkBlueColor,
        title: Text.rich(
          TextSpan(text: 'حرفي', style: AppStyles.text26BoldGold),
        ),
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight - 32,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: '${'مرحبا بك في'} ',
                              style: AppStyles.text26BoldDarkBlue.copyWith(
                                color: Theme.of(context).colorScheme.onSurface,
                              ),
                            ),
                            TextSpan(
                              text: 'حرفي',
                              style: AppStyles.text26BoldGold,
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 10),
                      Text(
                        'أختر نوع حسابك للمتابعة',
                        style: AppStyles.text16Bold,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Card(
                    shape: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    color: Theme.of(context).colorScheme.surface,
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Column(
                        children: [
                          ListTile(
                            title: Text(
                              'أنا عميل',
                              style: AppStyles.text20Bold,
                            ),
                            trailing: Icon(
                              Icons.person_outlined,
                              size: 30,
                              color: AppColors.goldColor,
                            ),
                          ),
                          Text(
                            'ابحث عن حرفيين موثوقين للمهام المنزلية',
                            style: AppStyles.text16Bold,
                          ),
                          SizedBox(height: 12),
                          CustomButton(
                            icon: Icons.person_3_outlined,
                            onPressed: () {
                              context.push(AppRoutes.home);
                            },
                            text: 'اختر كعميل',
                            color: Theme.of(context).colorScheme.primary,
                            iconColor: Colors.white,
                            textStyle: AppStyles.text16BoldWhite,
                          ),
                          SizedBox(height: 12),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Card(
                    shape: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    color: Theme.of(context).colorScheme.surface,
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Column(
                        children: [
                          ListTile(
                            title: Text(
                              'أنا حرفي',
                              style: AppStyles.text20Bold,
                            ),
                            trailing: Icon(
                              Icons.handyman_outlined,
                              size: 30,
                              color: AppColors.goldColor,
                            ),
                          ),
                          Text(
                            'ابحث عن حرفيين موثوقين للمهام المنزلية',
                            style: AppStyles.text16Bold,
                          ),
                          SizedBox(height: 12),
                          CustomButton(
                            icon: Icons.handyman,
                            iconColor: Colors.white,
                            onPressed: () {
                              context.push(AppRoutes.signUp);
                            },
                            text: 'اختر كحرفي',
                            color: AppColors.goldColor,
                            textStyle: AppStyles.text16BoldWhite,
                          ),
                          SizedBox(height: 12),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('هل لديك حساب؟', style: AppStyles.text20Bold),
                      TextButton(
                        onPressed: () {
                          context.push(AppRoutes.signIn);
                        },
                        child: Text(
                          'تسجيل الدخول',
                          style: AppStyles.text20Bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
