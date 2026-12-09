import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:herafi_app/core/app/router/hearfi_routes.dart';
import 'package:herafi_app/core/app/theme/herafi_colors.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';
import 'package:herafi_app/core/app/utils/l10n_extension.dart';
import 'package:herafi_app/core/widget/cutom_button.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.darkBlueColor,
        title: Text.rich(
          TextSpan(
            text: context.l10n.brandName,
            style: HerafiStyles.text26BoldGold,
          ),
        ),
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: '${context.l10n.welcomeGreeting} ',
                              style: HerafiStyles.text26BoldDarkBlue.copyWith(
                                color: Theme.of(context).colorScheme.onSurface,
                              ),
                            ),
                            TextSpan(
                              text: context.l10n.brandName,
                              style: HerafiStyles.text26BoldGold,
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 10),
                      Text(
                        context.l10n.welcomeChooseAccountType,
                        style: HerafiStyles.text16Bold,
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
                              context.l10n.welcomeCustomer,
                              style: HerafiStyles.text20Bold,
                            ),
                            trailing: Icon(
                              Icons.person_outlined,
                              size: 30,
                              color: AppColors.goldColor,
                            ),
                          ),
                          Text(
                            context.l10n.welcomeServiceDescription,
                            style: HerafiStyles.text16Bold,
                          ),
                          SizedBox(height: 12),
                          CustomButton(
                            icon: Icons.person_3_outlined,
                            onPressed: () {
                              context.push(HerafiRoutes.home);
                            },
                            text: context.l10n.welcomeChooseCustomer,
                            color: Theme.of(context).colorScheme.primary,
                            iconColor: Colors.white,
                            textStyle: HerafiStyles.text16BoldWhite,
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
                              context.l10n.welcomeProvider,
                              style: HerafiStyles.text20Bold,
                            ),
                            trailing: Icon(
                              Icons.handyman_outlined,
                              size: 30,
                              color: AppColors.goldColor,
                            ),
                          ),
                          Text(
                            context.l10n.welcomeServiceDescription,
                            style: HerafiStyles.text16Bold,
                          ),
                          SizedBox(height: 12),
                          CustomButton(
                            icon: Icons.handyman,
                            iconColor: Colors.white,
                            onPressed: () {
                              context.push(HerafiRoutes.emailSignUp);
                            },
                            text: context.l10n.welcomeChooseProvider,
                            color: AppColors.goldColor,
                            textStyle: HerafiStyles.text16BoldWhite,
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
                      Text(
                        context.l10n.welcomeHaveAccount,
                        style: HerafiStyles.text20Bold,
                      ),
                      TextButton(
                        onPressed: () {
                          context.push(HerafiRoutes.signIn);
                        },
                        child: Text(
                          context.l10n.welcomeSignIn,
                          style: HerafiStyles.text20Bold,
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
