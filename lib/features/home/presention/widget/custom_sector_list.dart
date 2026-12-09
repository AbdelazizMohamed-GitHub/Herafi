import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:herafi_app/core/app/model/service_category_model.dart';
import 'package:herafi_app/core/app/theme/herafi_colors.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';
import 'package:herafi_app/core/constant/data/app_list.dart';
import 'package:herafi_app/features/home/presention/cubits/home_cubit/home_cubit.dart';
import 'package:herafi_app/features/home/presention/cubits/home_cubit/home_state.dart';

/// قائمة القطاعات (حرفي / دكتور / طوارئ / نقل)
class CustomSectorList extends StatelessWidget {
  const CustomSectorList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, _) {
        final cubit = context.read<HomeCubit>();
        final scheme = Theme.of(context).colorScheme;
        return SizedBox(
          height: 38,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            scrollDirection: Axis.horizontal,
            physics: NeverScrollableScrollPhysics(),
            itemCount: Sector.values.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, i) {
              final sector = Sector.values[i];
              final selected = sector == cubit.selectedSector;
              final info = AppList.serviceList[i]; // الاسم واللون
              return GestureDetector(
                onTap: () => cubit.selectSector(sector),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selected ? scheme.primary : info.color,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: selected ? Colors.transparent : scheme.outline,
                    ),
                  ),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        info.imagePath,
                        width: 20,
                        height: 20,
                        fit: BoxFit.cover,
                        colorFilter: selected
                            ? const ColorFilter.mode(
                                Colors.white,
                                BlendMode.srcIn,
                              )
                            : null,
                      ),
                      SizedBox(width: 4),
                      Text(
                        info.name,
                        style: selected
                            ? HerafiStyles.text12BoldWhite
                            : HerafiStyles.text12BoldBlack.copyWith(
                                color: Colors.black,
                              ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

/// قائمة التصنيفات الفرعية (جراحة، عيون، أسنان...) حسب القطاع المختار
