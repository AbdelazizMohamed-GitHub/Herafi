import 'package:elBalad_app/core/app/utils/app_keys.dart';
import 'package:elBalad_app/core/services/service_locator.dart';
import 'package:elBalad_app/elbalad_app.dart';
import 'package:elBalad_app/firebase_options.dart';
import 'package:elBalad_app/observer.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await GoogleSignIn.instance.initialize(
    serverClientId:
        '317521341923-ctnuf4tetb8n4tovchtn5qk5tg2gpd8c.apps.googleusercontent.com',
  );
  Bloc.observer = AppBlocObserver();
  await Supabase.initialize(
    url: AppKeys.supbaseUrl,
    publishableKey: AppKeys.supbaseApiKey,
  );
  setupServiceLocator();

  runApp(const ElBaladApp());
}
