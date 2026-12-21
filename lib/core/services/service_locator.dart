import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:herafi_app/core/services/auth_service.dart';
import 'package:herafi_app/core/services/herfa_service.dart';
import 'package:herafi_app/core/services/location_service.dart';
import 'package:herafi_app/core/services/recent_herafi_service.dart';
import 'package:herafi_app/core/services/user_service.dart';
import 'package:herafi_app/features/auth/data/auth_repo_impl.dart';

import 'package:herafi_app/features/auth/domin/repo/auth_repo.dart';
import 'package:herafi_app/features/auth/presention/cubits/email_password_cubit/email_and_password_cubit.dart';
import 'package:herafi_app/features/auth/presention/cubits/google_cubit/google_cubit.dart';
import 'package:herafi_app/features/home/data/repo_impl/home_repo_impl.dart';
import 'package:herafi_app/features/home/data/repo_impl/search_repo_impl.dart';
import 'package:herafi_app/features/home/domin/repo/home_repo.dart';
import 'package:herafi_app/features/home/domin/repo/search_repo.dart';
import 'package:herafi_app/features/home/presention/cubits/home_cubit/home_cubit.dart';
import 'package:herafi_app/features/home/presention/cubits/search_cubit.dart/search_cubit.dart';
import 'package:herafi_app/features/profile/data/repo_impl/pofile_repo_impl.dart';
import 'package:herafi_app/features/profile/domin/repo/profile_repo.dart';
import 'package:herafi_app/features/profile/presention/cubit/profile_cubit.dart';
import 'package:herafi_app/features/settings/data/setting_repo_impl.dart';
import 'package:herafi_app/features/settings/domin/setting_repo.dart';
import 'package:herafi_app/features/settings/presention/cubit/accoun_setting_cubit.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  getIt.registerLazySingleton<GoogleSignIn>(() => GoogleSignIn.instance);
  getIt.registerLazySingleton<AuthService>(
    () => AuthService(
      googleSignIn: getIt<GoogleSignIn>(),
      auth: FirebaseAuth.instance,
      firestore: FirebaseFirestore.instance,
    ),
  );
  getIt.registerLazySingleton<UserService>(
    () => UserService(
      firestore: FirebaseFirestore.instance,
      auth: FirebaseAuth.instance,
      supabase: Supabase.instance.client,
    ),
  );
  getIt.registerLazySingleton<HomeService>(
    () => HomeService(firestore: FirebaseFirestore.instance),
  );
  getIt.registerLazySingleton<LocationService>(() => LocationService());
  getIt.registerLazySingleton<RecentHerafiService>(() => RecentHerafiService());

  getIt.registerLazySingleton<AuthRepo>(
    () => AuthRepoImpl(authService: getIt<AuthService>()),
  );

  getIt.registerLazySingleton<HomeRepo>(
    () => HomeRepoImpl(herfaService: getIt<HomeService>()),
  );
  getIt.registerLazySingleton<SearchRepo>(() => SearchRepoImpl());
  getIt.registerLazySingleton<ProfileRepo>(
    () => ProfileRepoImpl(
      userService: getIt<UserService>(),
      authService: getIt<AuthService>(),
    ),
  );
  getIt.registerLazySingleton<SettingRepo>(
    () => SettingRepoImpl(
      userService: getIt<UserService>(),
      authService: getIt<AuthService>(),
    ),
  );

  getIt.registerFactory<GoogleCubit>(() => GoogleCubit(getIt<AuthRepo>()));
  getIt.registerFactory<EmailAndPasswordCubit>(
    () => EmailAndPasswordCubit(getIt<AuthRepo>()),
  );
  getIt.registerFactory<HomeCubit>(
    () => HomeCubit(homeRepo: getIt<HomeRepo>()),
  );
  getIt.registerFactory<SearchCubit>(
    () => SearchCubit(searchRepo: getIt<SearchRepo>()),
  );
  getIt.registerFactory<ProfileCubit>(
    () => ProfileCubit(
      profileRepo: getIt<ProfileRepo>(),
      authRepo: getIt<AuthRepo>(),
    ),
  );
  getIt.registerFactory<AccountSettingCubit>(
    () => AccountSettingCubit(
      settingRepo: getIt<SettingRepo>(),
      authRepo: getIt<AuthRepo>(),
    ),
  );
}
