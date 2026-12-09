import 'package:flutter/material.dart';
import 'package:herafi_app/core/app/utils/l10n_extension.dart';
import 'package:go_router/go_router.dart';
import 'package:herafi_app/core/app/theme/herafi_colors.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';
import 'package:herafi_app/core/constant/assets/app_image.dart';

class AuthAppBarWidget extends StatelessWidget {
  const AuthAppBarWidget({super.key, required this.appbarTitle});
  final String appbarTitle;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      backgroundColor: AppColors.darkBlueColor,
      leading: IconButton(
        onPressed: () {
          context.pop();
        },
        icon: Icon(Icons.arrow_back_ios, color: Colors.white, size: 25),
      ),
      expandedHeight: 280,
      pinned: true,

      // يظهر بعد الـ scroll
      flexibleSpace: FlexibleSpaceBar(
        expandedTitleScale: 1.2,
        title: Text.rich(
          TextSpan(
            children: [
              TextSpan(text: appbarTitle, style: HerafiStyles.text26BoldWhite),
              TextSpan(
                text: ' ${context.l10n.brandName}',
                style: HerafiStyles.text26BoldGold,
              ),
            ],
          ),
        ),
        background: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [Image.asset(AppImage.logoLight, width: 250, height: 250)],
        ),
      ),
    );
  }
}
