import 'package:flutter/material.dart';
import 'package:elbalad_app/core/app/theme/app_style.dart';

class CustomProviderJobtitleWidget extends StatelessWidget {
  const CustomProviderJobtitleWidget({super.key, required this.jobTitle});
  final List jobTitle;
  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 8,
      children: [
        Text(
          jobTitle.map((title) => title.toString()).join(' & '),
          style: AppStyles.text14BoldGold,
        ),
      ],
    );
  }
}
