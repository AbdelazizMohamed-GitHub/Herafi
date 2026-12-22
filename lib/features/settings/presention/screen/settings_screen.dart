import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:elBalad_app/core/app/theme/app_style.dart';
import 'package:elBalad_app/core/services/service_locator.dart';
import 'package:elBalad_app/features/settings/presention/cubit/accoun_setting_cubit.dart';
import 'package:elBalad_app/features/settings/presention/widget/custom_setting_body_widget.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, required this.isCustomer});
  final bool isCustomer;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AccountSettingCubit>(),
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () => context.pop(),
            icon: const Icon(Icons.arrow_back_ios),
          ),
          centerTitle: true,
          title: Text('الإعدادات', style: AppStyles.text20RegularWhite),
        ),
        body: SafeArea(child: CustomSettingsBodyWidget(isCustomer: isCustomer)),
      ),
    );
  }
}
