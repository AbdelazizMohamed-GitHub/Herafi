import 'package:flutter/material.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';
import 'package:herafi_app/features/settings/presention/widget/custom_setting_body_widget.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('الإعدادات', style: HerafiStyles.text20White),
      ),
      body: const SafeArea(child: CustomSettingsBodyWidget()),
    );
  }
}
