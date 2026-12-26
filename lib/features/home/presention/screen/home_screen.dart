import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:elbalad_app/core/app/theme/app_style.dart';
import 'package:elbalad_app/core/router/app_routes.dart';
import 'package:elbalad_app/core/services/service_locator.dart';
import 'package:elbalad_app/core/app/constant/assets/app_image.dart';
import 'package:elbalad_app/features/home/presention/cubits/home_cubit/home_cubit.dart';
import 'package:elbalad_app/features/home/presention/widget/custom_category_list.dart';
import 'package:elbalad_app/features/home/presention/widget/custom_sector_list.dart';
import 'package:elbalad_app/features/home/presention/widget/custom_home_list.dart';
import 'package:elbalad_app/features/home/presention/screen/search_screen.dart';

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
                AppRoutes.search,
                extra: SearchScreenArgs(
                  fanyList: context.read<HomeCubit>().allHerafiList,
                  sector: context.read<HomeCubit>().selectedSector,
                ),
              ),
              icon: const Icon(Icons.search),
            ),
          ),
          actions: [
            FirebaseAuth.instance.currentUser == null
                ? IconButton(
                    onPressed: () =>
                        context.push(AppRoutes.settings, extra: true),
                    icon: const Icon(
                      Icons.settings_outlined,
                      color: Colors.white,
                      size: 26,
                    ),
                  )
                : Padding(
                    padding: const EdgeInsetsDirectional.only(end: 12),
                    child: GestureDetector(
                      onTap: () => context.push(AppRoutes.profile),
                      child: const CircleAvatar(
                        radius: 17,
                        backgroundImage: AssetImage(AppImage.emptyUserPicture),
                      ),
                    ),
                  ),
          ],
          title: Text('الرئيسية'),
        ),
        body: Builder(
          builder: (context) {
            return RefreshIndicator(
              onRefresh: () => context.read<HomeCubit>().getHomeData(),
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 10),
                        const CustomSectorList(),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          child: Text('التصنيفات', style: AppStyles.text20Bold),
                        ),
                        SizedBox(
                          height:
                              58 +
                              MediaQuery.textScalerOf(context).scale(12) * 2.4,
                          child: const CustomCategoryList(),
                        ),
                        const Divider(thickness: 1),
                      ],
                    ),
                  ),
                  const CustomHomeList(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
