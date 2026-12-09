import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:herafi_app/core/app/router/hearfi_routes.dart';
import 'package:herafi_app/core/app/theme/herafi_colors.dart';
import 'package:herafi_app/features/profile/presention/widget/custom_profile_detail_tile.dart';
import 'package:herafi_app/features/settings/presention/cubit/settings_cubit.dart';
import 'package:herafi_app/features/settings/presention/cubit/settings_state.dart';
import 'package:url_launcher/url_launcher.dart';

class CustomProfileSettingsSection extends StatelessWidget {
  const CustomProfileSettingsSection({super.key});

  void _showLanguageSheet(BuildContext context, Locale current) {
    final cubit = context.read<SettingsCubit>();
    showModalBottomSheet(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final entry in const {
              'ar': 'العربية',
              'en': 'English',
            }.entries)
              ListTile(
                title: Text(entry.value),
                trailing: current.languageCode == entry.key
                    ? const Icon(Icons.check, color: AppColors.goldColor)
                    : null,
                onTap: () {
                  cubit.setLocale(Locale(entry.key));
                  Navigator.pop(sheetContext);
                },
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsCubit, SettingsState>(
      builder: (context, settings) {
        final isDark = settings.themeMode == ThemeMode.dark;
        final isArabic = settings.locale.languageCode == 'ar';

        return Column(
          children: [
            CustomProfileDetailTileWidget(
              icon: Icons.language,
              label: 'اللغة',
              value: isArabic ? 'العربية' : 'English',
              ontap: () => _showLanguageSheet(context, settings.locale),
            ),
            CustomProfileDetailTileWidget(
              icon: isDark ? Icons.dark_mode : Icons.light_mode,
              label: 'الثيم',
              value: isDark ? 'داكن (اضغط للتغيير)' : 'فاتح (اضغط للتغيير)',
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