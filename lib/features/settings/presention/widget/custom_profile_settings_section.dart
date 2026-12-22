import 'package:flutter/material.dart';
import 'package:elBalad_app/core/app/constant/data/app_constantat.dart';
import 'package:elBalad_app/core/app/utils/app_functions.dart';
import 'package:elBalad_app/features/profile/presention/widget/custom_profile_detail_tile.dart';

import 'package:url_launcher/url_launcher.dart';

class CustomProfileSettingsSection extends StatelessWidget {
  const CustomProfileSettingsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomProfileDetailTileWidget(
          icon: Icons.privacy_tip_outlined,
          label: 'الخصوصية',
          value: 'سياسة الخصوصية وإعدادات الحساب',
          ontap: () async {
            print("object111111111111111111111111111111");
            await launchUrl(
              Uri.parse('https://your-site.com/privacy'),
              mode: LaunchMode.externalApplication,
            );
          },
        ),
        CustomProfileDetailTileWidget(
          icon: Icons.email_outlined,
          label: "المطور",
          value: "التواصل مع مطور التطبيق",
          ontap: () => AppFunctions.openUrlFromExternalApplication(
            context: context,
            url: AppConstantat.appDeveloperEmail,
            type: ExternalApplicationUrlType.gmail,
          ),
        ),
      ],
    );
  }
}
