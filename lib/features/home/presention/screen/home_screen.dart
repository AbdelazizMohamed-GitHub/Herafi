import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:herafi_app/core/app/router/hearfi_routes.dart';
import 'package:herafi_app/core/app/di/service_locator.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';
import 'package:herafi_app/core/constant/assets/app_image.dart';
import 'package:herafi_app/core/constant/data/app_list.dart';
import 'package:herafi_app/features/home/presention/cubits/home_cubit/home_cubit.dart';
import 'package:herafi_app/features/home/presention/cubits/home_cubit/home_state.dart';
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
                ? const SizedBox(width: 12)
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
          title: const Text('الرئيسية'),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            const CustomSectorList(),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.only(right: 16, bottom: 8),
              child: Text('التصنيفات', style: HerafiStyles.text20Black),
            ),
            const SizedBox(height: 80, child: CustomCategoryList()),
            const Divider(thickness: 1),
            const Expanded(child: CustomHerafiList()),
          ],
        ),
      ),
    );
  }
}
