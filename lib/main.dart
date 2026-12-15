import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:herafi_app/core/services/service_locator.dart';
import 'package:herafi_app/core/app/herafi_app.dart';
import 'package:herafi_app/core/app/utils/app_keys.dart';
import 'package:herafi_app/firebase_options.dart';
import 'package:herafi_app/observer.dart';
import 'package:herafi_app/features/settings/presention/cubit/settings_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
 await GoogleSignIn.instance.initialize(
    serverClientId: '317521341923-ctnuf4tetb8n4tovchtn5qk5tg2gpd8c.apps.googleusercontent.com',
  );
  Bloc.observer = AppBlocObserver();
  await Supabase.initialize(
    url: AppKeys.supbaseUrl,
    publishableKey: AppKeys.supbaseApiKey,
  );
  setupServiceLocator();
  final prefs = await SharedPreferences.getInstance();
  final settingsCubit = SettingsCubit(prefs);
  await FirebaseAuth.instance.setLanguageCode('ar');
  runApp(BlocProvider.value(value: settingsCubit, child: const HerafiApp()));
}
