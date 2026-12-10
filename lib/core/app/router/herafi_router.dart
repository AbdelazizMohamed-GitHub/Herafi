import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:herafi_app/core/app/di/service_locator.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/core/app/router/hearfi_routes.dart';
import 'package:herafi_app/core/app/theme/animation.dart';
import 'package:herafi_app/core/constant/data/app_list.dart';
import 'package:herafi_app/features/auth/presention/screens/checkauthscreen.dart';
import 'package:herafi_app/features/auth/presention/screens/sign_in_screen.dart';
import 'package:herafi_app/features/auth/presention/screens/sign_up_screen.dart';
import 'package:herafi_app/features/auth/presention/screens/email_sign_up_screen.dart';
import 'package:herafi_app/features/auth/domin/entity/user_entity.dart';
import 'package:herafi_app/features/home/presention/screen/search_result_screen.dart';
import 'package:herafi_app/features/home/presention/screen/search_screen.dart';
import 'package:herafi_app/features/profile/presention/cubit/profile_cubit.dart';
import 'package:herafi_app/features/profile/presention/screen/edit_profile_screen.dart';
import 'package:herafi_app/features/profile/presention/screen/profile_screen.dart';
import 'package:herafi_app/features/home/presention/screen/home_screen.dart';
import 'package:herafi_app/features/settings/presention/screen/settings_screen.dart';
import 'package:herafi_app/features/welcome/presentation/screen/welcom_screen.dart';

final appRouter = GoRouter(
  initialLocation: HerafiRoutes.checkAuth,

  routes: [
    GoRoute(
      path: HerafiRoutes.checkAuth,
      builder: (context, state) => const CheckAuthScreen(),
    ),
    GoRoute(
      path: HerafiRoutes.welcome,
      builder: (context, state) => const WelcomeScreen(),
    ),
    GoRoute(
      path: HerafiRoutes.signIn,
      builder: (context, state) => const SignInScreen(),
    ),
    GoRoute(
      path: HerafiRoutes.signUp,
      builder: (context, state) {
        final extra = state.extra;
        final firebaseUser = FirebaseAuth.instance.currentUser;
        final user = extra is UserEntity
            ? extra
            : firebaseUser == null
            ? null
            : UserEntity(
                uid: firebaseUser.uid,
                name: firebaseUser.displayName ?? '',
                email: firebaseUser.email ?? '',
                photoUrl: firebaseUser.photoURL,
                createdAt: firebaseUser.metadata.creationTime,
              );
        return SignUpScreen(user: user);
      },
    ),
    GoRoute(
      path: HerafiRoutes.emailSignUp,
      builder: (context, state) => const EmailSignUpScreen(),
    ),
    GoRoute(
      path: HerafiRoutes.home,
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: HerafiRoutes.search,
      builder: (context, state) {
        final args = state.extra as SearchScreenArgs?;
        return SearchScreen(
          herafiList: args?.herafiList ?? [],
          sector: args?.sector ?? Sector.herafi,
        );
      },
    ),
    GoRoute(
      path: HerafiRoutes.searchResult,
      builder: (context, state) {
        final herafiList = state.extra as List<ServiceProviderModel>?;

        return SearchResultScreen(herafiResultList: herafiList ?? []);
      },
    ),
    ShellRoute(
      pageBuilder: (context, state, child) {
        return HearfiAnimation.buildFadeSlidePage(
          state: state,
          child: BlocProvider(
            create: (context) => getIt<ProfileCubit>(),
            child: child,
          ),
        );
      },
      routes: [
        GoRoute(
          path: HerafiRoutes.profile,
          builder: (context, state) {
            final herafi = state.extra as ServiceProviderModel?;
            return ProfileScreen(herafi: herafi);
          },
        ),
        GoRoute(
          path: HerafiRoutes.editProfile,
          builder: (context, state) =>
              EditProfileScreen(herafi: state.extra as ServiceProviderModel),
        ),
        GoRoute(
          path: HerafiRoutes.settings,
          builder: (context, state) =>
              SettingsScreen(isCustomer: state.extra as bool? ?? true),
        ),
      ],
    ),
  ],
 
  
  
);
