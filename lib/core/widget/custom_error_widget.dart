import 'package:flutter/material.dart';
import 'package:elBalad_app/core/app/theme/app_colors.dart';
import 'package:elBalad_app/core/app/theme/app_style.dart';
import 'package:elBalad_app/core/widget/cutom_button.dart';

class CustomErrorWidget extends StatelessWidget {
  const CustomErrorWidget({
    super.key,
    required this.errorMessage,
    required this.onRetry,
    this.isHome = false,
  });
  final String errorMessage;
  final VoidCallback onRetry;
  final bool isHome;
  @override
  Widget build(BuildContext context) {
    final errorColor = Theme.of(context).colorScheme.error;
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          isHome ? SizedBox() : Icon(Icons.error, size: 50, color: errorColor),
          SizedBox(height: 10),
          Text(
            errorMessage,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18, color: errorColor),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: CustomButton(
              onPressed: onRetry,
              icon: Icons.refresh,
              iconColor: Colors.white,
              text: "إعادة المحاولة",
              color: AppColors.primaryColor,
              textStyle: AppStyles.text16BoldWhite,
            ),
          ),
          // TextButton(
          //   onPressed: onRetry,
          //   child: Text('إعادة المحاولة', style: AppStyles.text16GoldBold),
          // ),
        ],
      ),
    );
  }
}
