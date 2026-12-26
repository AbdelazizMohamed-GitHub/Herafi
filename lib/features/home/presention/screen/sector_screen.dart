import 'package:elbalad_app/core/app/constant/data/app_list.dart';
import 'package:elbalad_app/core/router/app_routes.dart';
import 'package:elbalad_app/core/services/service_locator.dart';
import 'package:elbalad_app/features/home/presention/cubits/home_cubit/home_cubit.dart';
import 'package:elbalad_app/features/home/presention/screen/search_screen.dart';
import 'package:elbalad_app/features/home/presention/widget/custom_back_button.dart';
import 'package:elbalad_app/features/home/presention/widget/custom_category_list.dart';
import 'package:elbalad_app/features/home/presention/widget/custom_home_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SectorScreen extends StatelessWidget {
  const SectorScreen({super.key, required this.sector});

  final Sector sector;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<HomeCubit>()
        ..selectedSector = sector
        ..getHomeData(),
      child: Builder(
        builder: (context) {
          final cubit = context.read<HomeCubit>();

          return Scaffold(
            appBar: AppBar(
              leading: CustomBackButton(),
              title: Text(AppList.serviceList[sector.index].name),
              actions: [
                IconButton(
                  onPressed: () => context.push(
                    AppRoutes.search,
                    extra: SearchScreenArgs(
                      fanyList: cubit.allHerafiList,
                      sector: sector,
                    ),
                  ),
                  icon: const Icon(Icons.search),
                ),
              ],
            ),
            body: RefreshIndicator(
              onRefresh: cubit.getHomeData,
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(
                    child: Column(
                      children: [
                        const SizedBox(height: 12),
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
            ),
          );
        },
      ),
    );
  }
}
