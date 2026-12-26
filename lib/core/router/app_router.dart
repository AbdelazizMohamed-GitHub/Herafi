import 'package:elbalad_app/features/home/presention/screen/sector_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:elbalad_app/core/services/service_locator.dart';
import 'package:elbalad_app/core/app/model/service_provider_model.dart';
import 'package:elbalad_app/core/router/app_routes.dart';
import 'package:elbalad_app/core/app/theme/app_animation.dart';
import 'package:elbalad_app/core/app/constant/data/app_list.dart';
import 'package:elbalad_app/features/auth/presention/screens/sign_in_screen.dart';
import 'package:elbalad_app/features/auth/presention/screens/sign_up_screen.dart';
import 'package:elbalad_app/features/home/presention/screen/search_result_screen.dart';
import 'package:elbalad_app/features/home/presention/screen/search_screen.dart';
import 'package:elbalad_app/features/profile/presention/cubit/profile_cubit.dart';
import 'package:elbalad_app/features/profile/presention/screen/edit_profile_screen.dart';
import 'package:elbalad_app/features/profile/presention/screen/image_viewer_screen.dart';
import 'package:elbalad_app/features/profile/presention/screen/profile_screen.dart';
import 'package:elbalad_app/features/home/presention/screen/home_screen.dart';
import 'package:elbalad_app/features/settings/presention/screen/settings_screen.dart';
import 'package:elbalad_app/features/welcome/presentation/screen/welcom_screen.dart';

class ImageViewerArgs {
  final String imageUrl;
  final Object heroTag;

  const ImageViewerArgs({required this.imageUrl, required this.heroTag});
}

final appRouter = GoRouter(
  initialLocation: FirebaseAuth.instance.currentUser == null
      ? AppRoutes.welcome
      : AppRoutes.home,

  routes: [
    GoRoute(
      path: AppRoutes.welcome,
      builder: (context, state) => const WelcomeScreen(),
    ),
    GoRoute(
      path: AppRoutes.signIn,
      builder: (context, state) => const SignInScreen(),
    ),
    GoRoute(
      path: AppRoutes.signUp,
      builder: (context, state) {
        return SignUpScreen();
      },
    ),
    GoRoute(
      path: AppRoutes.home,
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: AppRoutes.sector,
      pageBuilder: (context, state) => AppAnimation.buildFadePage(
        state: state,
        child: SectorScreen(sector: state.extra as Sector? ?? Sector.elBald),
      ),
    ),
    GoRoute(
      path: AppRoutes.search,
      builder: (context, state) {
        final args = state.extra as SearchScreenArgs?;
        return SearchScreen(
          providerList: args?.providerList ?? [],
          sector: args?.sector ?? Sector.elBald,
        );
      },
    ),
    GoRoute(
      path: AppRoutes.searchResult,
      builder: (context, state) {
        final fanyList = state.extra as List<ServiceProviderModel>?;

        return SearchResultScreen(elBaldResultList: fanyList ?? []);
      },
    ),
    ShellRoute(
      pageBuilder: (context, state, child) {
        return AppAnimation.buildFadeSlidePage(
          state: state,
          child: BlocProvider(
            create: (context) => getIt<ProfileCubit>(),
            child: child,
          ),
        );
      },
      routes: [
        GoRoute(
          path: AppRoutes.profile,
          builder: (context, state) {
            final elBald = state.extra as ServiceProviderModel?;
            return ProfileScreen(serviceProvider: elBald);
          },
        ),
        GoRoute(
          path: AppRoutes.imageViewer,
          builder: (context, state) {
            final args = state.extra as ImageViewerArgs;

            return ImageViewerScreen(
              imageUrl: args.imageUrl,
              heroTag: args.heroTag,
            );
          },
        ),
        GoRoute(
          path: AppRoutes.editProfile,
          builder: (context, state) =>
              EditProfileScreen(elBald: state.extra as ServiceProviderModel),
        ),
        GoRoute(
          path: AppRoutes.settings,
          builder: (context, state) =>
              SettingsScreen(isCustomer: state.extra as bool? ?? true),
        ),
      ],
    ),
  ],
);
