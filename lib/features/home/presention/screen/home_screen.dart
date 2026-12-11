import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:herafi_app/core/app/router/hearfi_routes.dart';
import 'package:herafi_app/core/services/service_locator.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';
import 'package:herafi_app/core/app/utils/l10n_extension.dart';
import 'package:herafi_app/core/constant/assets/app_image.dart';
import 'package:herafi_app/features/home/presention/cubits/home_cubit/home_cubit.dart';
import 'package:herafi_app/features/home/presention/widget/custom_category_list.dart';
import 'package:herafi_app/features/home/presention/widget/custom_sector_list.dart';
import 'package:herafi_app/features/home/presention/widget/custom_herafi_list.dart';
import 'package:herafi_app/features/home/presention/screen/search_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<HomeCubit>()..getHomeData(),
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          leadingWidth: 56,
          leading: Builder(
            builder: (context) => IconButton(
              onPressed: () => context.push(
                HerafiRoutes.search,
                extra: SearchScreenArgs(
                  herafiList: context.read<HomeCubit>().allHerafiList,
                  sector: context.read<HomeCubit>().selectedSector,
                ),
              ),
              icon: const Icon(Icons.search),
            ),
          ),
          actions: [
            FirebaseAuth.instance.currentUser == null
                ? IconButton(
                    onPressed: () => context.push(HerafiRoutes.settings, extra: true),
                    icon: const Icon(
                      Icons.settings_outlined,
                      color: Colors.white,
                      size: 26,
                    ),
                  )
                : Padding(
                    padding: const EdgeInsetsDirectional.only(end: 12),
                    child: GestureDetector(
                      onTap: () => context.push(HerafiRoutes.profile),
                      child: const CircleAvatar(
                        radius: 17,
                        backgroundImage: AssetImage(AppImage.emptyUserPicture),
                      ),
                    ),
                  ),
          ],
          title: Text(context.l10n.homeTitle),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            const CustomSectorList(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              child: Text(
                context.l10n.homeCategoriesTitle,
                style: HerafiStyles.text20Bold,
              ),
            ),
            const SizedBox(height: 100, child: CustomCategoryList()),
            const Divider(thickness: 1),
            const Expanded(child: CustomHerafiList()),
          ],
        ),
      ),
    );
  }
}
