import 'package:flutter/material.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';

class CustomHerafiJobtitleWidget extends StatelessWidget {
  const CustomHerafiJobtitleWidget({super.key, required this.jobTitle});
  final List jobTitle;
  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 8,
      children: [
        Text(
          jobTitle.map((title) => title.toString()).join(' و '),
          style: HerafiStyles.text14BoldGold,
        ),
      ],
    );
  }
}
