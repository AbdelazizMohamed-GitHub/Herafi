import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:herafi_app/features/profile/presention/widget/custom_profile_detail_tile.dart';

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
                await launchUrl(
                  Uri.parse('https://your-site.com/privacy'),
                  mode: LaunchMode.externalApplication,
                );
              },
            ),
          ],
        );
 
  }
}
