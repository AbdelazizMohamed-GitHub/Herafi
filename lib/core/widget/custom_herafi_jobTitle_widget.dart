import 'package:flutter/material.dart';
import 'package:herafi_app/core/app/utils/l10n_extension.dart';
import 'package:herafi_app/core/app/utils/localized_labels.dart';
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
          jobTitle
              .map((title) => localizedCategoryName(title.toString(), context))
              .join(' ${context.l10n.commonAnd} '),
          style: HerafiStyles.text14BoldGold,
        ),
      ],
    );
  }
}
