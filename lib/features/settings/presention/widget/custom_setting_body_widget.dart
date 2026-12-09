import 'package:flutter/material.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';
import 'package:herafi_app/core/app/utils/l10n_extension.dart';
import 'package:herafi_app/features/settings/presention/widget/custom_account_management_widget.dart';
import 'package:herafi_app/features/settings/presention/widget/custom_profile_settings_section.dart';

class CustomSettingsBodyWidget extends StatelessWidget {
  const CustomSettingsBodyWidget({super.key, required this.isCustomer});
  final bool isCustomer;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            context.l10n.settingsAppPreferences,
            style: HerafiStyles.text20BoldBlack,
          ),
          const SizedBox(height: 12),
          const CustomProfileSettingsSection(),
          const SizedBox(height: 28),
           isCustomer?  const SizedBox.shrink():const CustomAccountManagementWidget(),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
