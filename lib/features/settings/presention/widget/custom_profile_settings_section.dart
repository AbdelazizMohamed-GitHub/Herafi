import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:herafi_app/features/profile/presention/widget/custom_profile_detail_tile.dart';
import 'package:herafi_app/features/settings/presention/cubit/settings_cubit.dart';
import 'package:herafi_app/features/settings/presention/cubit/settings_state.dart';
import 'package:url_launcher/url_launcher.dart';

class CustomProfileSettingsSection extends StatelessWidget {
  const CustomProfileSettingsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsCubit, SettingsState>(
      builder: (context, settings) {
        final isDark = settings.themeMode == ThemeMode.dark;
        return Column(
          children: [
            CustomProfileDetailTileWidget(
              icon: isDark ? Icons.dark_mode : Icons.light_mode,
              label: 'الثيم',
              value: isDark
                  ? 'داكن (اضغط للتغيير)'
                  : 'فاتح (اضغط للتغيير)',
              ontap: () => context.read<SettingsCubit>().setThemeMode(
                isDark ? ThemeMode.light : ThemeMode.dark,
              ),
            ),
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
      },
    );
  }
}
