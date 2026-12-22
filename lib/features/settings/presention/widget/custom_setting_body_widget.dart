import 'package:flutter/material.dart';
import 'package:elBalad_app/core/app/theme/app_style.dart';
import 'package:elBalad_app/features/settings/presention/widget/custom_account_management_widget.dart';
import 'package:elBalad_app/features/settings/presention/widget/custom_profile_settings_section.dart';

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
          Text('تفضيلات التطبيق', style: AppStyles.text20Bold),
          const SizedBox(height: 12),
          const CustomProfileSettingsSection(),
          const SizedBox(height: 28),
          isCustomer
              ? const SizedBox.shrink()
              : CustomAccountManagementWidget(),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
