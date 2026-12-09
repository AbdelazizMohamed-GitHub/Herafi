import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:herafi_app/core/app/theme/herafi_colors.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';
import 'package:herafi_app/core/constant/data/app_list.dart';
import 'package:herafi_app/features/home/presention/cubits/home_cubit/home_cubit.dart';
import 'package:herafi_app/features/home/presention/cubits/home_cubit/home_state.dart';

class CustomCategoryList extends StatelessWidget {
  const CustomCategoryList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, _) {
        final cubit = context.read<HomeCubit>();
        final categories = cubit.selectedSector.serviceCategories;
        final selectedName = cubit.selectedCategory;

        return ListView.builder(
          // key بيرجّع الـ scroll لأول القائمة لما القطاع يتغير
          key: ValueKey(cubit.selectedSector),
          scrollDirection: Axis.horizontal,
          itemCount: categories.length,
          itemBuilder: (context, index) {
            final category = categories[index];
            final selected = category.name == selectedName;

            return Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Column(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => cubit.selectCategory(category.name),
                      child: Container(
                        margin: const EdgeInsets.only(left: 2),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 2,
                        ),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: selected
                              ? HerafiColors.darkBlueColor
                              : category.color,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            width: 0.5,
                            color: Color.lerp(
                              category.color,
                              Colors.black,
                              0.3,
                            )!,
                          ),
                        ),
                        child: SvgPicture.asset(
                          category.imagePath,
                          fit: BoxFit.cover,
                          width: 24,
                          height: 24,
                          colorFilter: selected
                              ? const ColorFilter.mode(
                                  HerafiColors.goldColor,
                                  BlendMode.srcIn,
                                )
                              : null,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(category.name, style: HerafiStyles.text14BoldBlack),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
