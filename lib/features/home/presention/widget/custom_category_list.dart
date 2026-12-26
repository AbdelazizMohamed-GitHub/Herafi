import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:elbalad_app/core/app/theme/app_colors.dart';
import 'package:elbalad_app/core/app/constant/data/app_list.dart';
import 'package:elbalad_app/features/home/presention/cubits/home_cubit/home_cubit.dart';
import 'package:elbalad_app/features/home/presention/cubits/home_cubit/home_state.dart';

class CustomCategoryList extends StatelessWidget {
  const CustomCategoryList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, _) {
        // فوق الـ return ListView.separated
        final itemWidth = MediaQuery.textScalerOf(
          context,
        ).scale(62).clamp(62.0, 90.0);
        final cubit = context.read<HomeCubit>();
        final scheme = Theme.of(context).colorScheme;
        final categories = cubit.selectedSector.serviceCategories;
        final selectedName = cubit.selectedCategory;

        return ListView.separated(
          // key بيرجّع الـ scroll لأول القائمة لما القطاع يتغير
          key: ValueKey(cubit.selectedSector),
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsetsDirectional.symmetric(horizontal: 12),
          itemCount: categories.length,
          separatorBuilder: (_, _) => const SizedBox(width: 4),
          itemBuilder: (context, index) {
            final category = categories[index];
            final selected = category.name == selectedName;

            return GestureDetector(
              onTap: () => cubit.selectCategory(category.name),
              behavior: HitTestBehavior.opaque,
              child: SizedBox(
                width: itemWidth,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedContainer(
                      width: 60,
                      height: 50,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: selected
                            ? AppColors.primaryColor
                            : category.color,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          width: selected ? 1.5 : 0.5,
                          color: selected
                              ? AppColors.secondaryColor
                              : scheme.outline,
                        ),
                      ),
                      duration: Duration(microseconds: 1600),
                      child: SvgPicture.asset(
                        category.imagePath,
                        width: 30,
                        height: 30,
                        fit: BoxFit.contain,
                        colorFilter: selected
                            ? const ColorFilter.mode(
                                AppColors.secondaryColor,
                                BlendMode.srcIn,
                              )
                            : null,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      category.name,
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.2,
                        fontWeight: FontWeight.bold,
                        // اللون من خلفية الصفحة مش من المربع
                        color: selected
                            ? scheme.onSurface
                            : scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
