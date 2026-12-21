import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:herafi_app/core/app/constant/assets/app_image.dart';
import 'package:herafi_app/core/app/constant/data/app_list.dart';
import 'package:herafi_app/core/app/failure/app_failure.dart';
import 'package:herafi_app/core/loading/custom_home_loading.dart';
import 'package:herafi_app/core/widget/custom_error_widget.dart';
import 'package:herafi_app/features/home/presention/cubits/home_cubit/home_cubit.dart';
import 'package:herafi_app/features/home/presention/cubits/home_cubit/home_state.dart';
import 'package:herafi_app/features/home/presention/widget/custom_provider_item_widget.dart';

class CustomHomeList extends StatelessWidget {
  const CustomHomeList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state is GetHomeDataLoading) {
          return const CustomHomeLoadingWidget();
        }

        if (state is HomeError) {
          return Column(
            children: [
              if (state.failure.isNoInternet)
                Image.asset(
                  AppImage.noInternet,
                  width: 260,
                  height: 300,
                  fit: BoxFit.cover,
                ),
              CustomErrorWidget(isHome: true,
                errorMessage: state.failure.message.toString(),
                onRetry: () => context.read<HomeCubit>().getHomeData(),
              ),
            ],
          );
        }

        if (state is HomeLoaded) {
          final sector = context.select((HomeCubit c) => c.selectedSector);
          // ...
          final sectorName = AppList.serviceList[sector.index].name;

          if (state.herafiList.isEmpty) {
            return Center(
              child: Text(
                sector.index == 2
                    ? 'لا يوجد بيانات'
                    : 'لا يوجد $sectorName في هذا التصنيف',
                style: const TextStyle(fontSize: 20),
              ),
            );
          }

          return ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            itemCount: state.herafiList.length,
            separatorBuilder: (_, _) => const Divider(thickness: 0.8),
            itemBuilder: (_, index) {
              return CustomProviderItemWidget(
                provider: state.herafiList[index],
              );
            },
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
