import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:herafi_app/core/app/router/herafi_router.dart';
import 'package:herafi_app/core/app/theme/app_theme.dart';
import 'package:herafi_app/features/settings/presention/cubit/settings_cubit.dart';
import 'package:herafi_app/features/settings/presention/cubit/settings_state.dart';
import 'package:herafi_app/l10n/app_localizations.dart';

class HerafiApp extends StatelessWidget {
  const HerafiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsCubit, SettingsState>(
      builder: (context, settings) {
        final isArabic = settings.locale.languageCode == 'ar';
        return MaterialApp.router(
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: settings.themeMode,
          locale: settings.locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          routerConfig: appRouter,
          debugShowCheckedModeBanner: false,
          onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
        );
      },
    );
  }
}
