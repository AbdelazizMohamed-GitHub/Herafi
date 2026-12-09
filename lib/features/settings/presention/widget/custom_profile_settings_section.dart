import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:herafi_app/core/app/router/hearfi_routes.dart';
import 'package:herafi_app/core/app/theme/herafi_colors.dart';
import 'package:herafi_app/core/app/utils/l10n_extension.dart';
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
            for (final entry in {
              'ar': context.l10n.languageArabic,
              'en': context.l10n.languageEnglish,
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
        return Column(
          children: [
            CustomProfileDetailTileWidget(
              icon: Icons.language,
              label: context.l10n.settingsLanguageLabel,
              value: settings.locale.languageCode == 'ar'
                  ? context.l10n.settingsLanguageArabicName
                  : context.l10n.settingsLanguageEnglishName,
              ontap: () => _showLanguageSheet(context, settings.locale),
            ),
            CustomProfileDetailTileWidget(
              icon: isDark ? Icons.dark_mode : Icons.light_mode,
              label: context.l10n.settingsThemeLabel,
              value: isDark
                  ? context.l10n.settingsThemeDarkCurrent
                  : context.l10n.settingsThemeLightCurrent,
              ontap: () => context.read<SettingsCubit>().setThemeMode(
                    isDark ? ThemeMode.light : ThemeMode.dark,
                  ),
            ),
            CustomProfileDetailTileWidget(
              icon: Icons.privacy_tip_outlined,
              label: context.l10n.settingsPrivacyLabel,
              value: context.l10n.settingsPrivacyDescription,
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