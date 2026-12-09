import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:herafi_app/core/app/failure/failure_localization.dart';
import 'package:herafi_app/core/app/utils/l10n_extension.dart';
import 'package:herafi_app/core/app/utils/localized_labels.dart';
import 'package:herafi_app/core/loading/custom_home_loading.dart';
import 'package:herafi_app/core/widget/custom_error_widget.dart';
import 'package:herafi_app/features/home/presention/cubits/home_cubit/home_cubit.dart';
import 'package:herafi_app/features/home/presention/cubits/home_cubit/home_state.dart';
import 'package:herafi_app/features/home/presention/widget/custom_herafi_item_widget.dart';

class CustomHerafiList extends StatelessWidget {
  const CustomHerafiList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state is GetHomeDataLoading) {
          return const CustomHomeLoadingWidget();
        }

        if (state is HomeError) {
          return CustomErrorWidget(
            errorMessage: state.failure.localizedMessage(context),
            onRetry: () => context.read<HomeCubit>().getHomeData(),
          );
        }

        if (state is HomeLoaded) {
          final sector = context.select((HomeCubit c) => c.selectedSector);
          // ...
          final sectorName = sector.localizedName(context);

          if (state.herafiList.isEmpty) {
            return Center(
              child: Padding(
                padding: EdgeInsets.only(top: 20),
                child: Text(
                  sector.index == 2
                      ? context.l10n.commonNoData
                      : context.l10n.commonNoProvidersInCategory(sectorName),
                  style: const TextStyle(fontSize: 20),
                ),
              ),
            );
          }

          return ListView.separated(
           physics: const NeverScrollableScrollPhysics(),
            itemCount: state.herafiList.length,
            separatorBuilder: (_, _) => const Divider(thickness: 0.8),
            itemBuilder: (_, index) {
              return CustomHerafiItemWidget(herafi: state.herafiList[index]);
            },
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
