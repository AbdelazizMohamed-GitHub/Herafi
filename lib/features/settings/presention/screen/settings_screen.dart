import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';
import 'package:herafi_app/core/app/utils/l10n_extension.dart';
import 'package:herafi_app/features/settings/presention/widget/custom_setting_body_widget.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, required this.isCustomer});
final bool isCustomer;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: IconButton(
            onPressed: () => context.pop(),
            icon: const Icon(Icons.arrow_back_ios),
          ) ,
        centerTitle: true,
        title: Text(context.l10n.settingsTitle, style: HerafiStyles.text20White),
      ),
      body:  SafeArea(child: CustomSettingsBodyWidget(isCustomer: isCustomer)),
    );
  }
}
