import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:herafi_app/core/app/theme/herafi_colors.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';
import 'package:herafi_app/core/constant/data/app_list.dart';
import 'package:herafi_app/features/home/presention/cubits/home_cubit/home_cubit.dart';
import 'package:herafi_app/features/home/presention/cubits/home_cubit/home_state.dart';

class CustomCategoryList extends StatefulWidget {
  const CustomCategoryList({super.key});

  @override
  State<CustomCategoryList> createState() => _CustomCategoryListState();
}

class _CustomCategoryListState extends State<CustomCategoryList> {
  int? selectedIndex;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        return ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: AppList.herfaList.length,

          itemBuilder: (BuildContext context, int index) {
            return Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () async {
                        setState(() {
                          selectedIndex = index;
                        });
                        await context.read<HomeCubit>().setSelectedCategory(
                          AppList.herfaList[index].name,
                        );
                      },
                      child: Container(
                        margin: EdgeInsets.only(left: 2),
                        padding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        alignment: Alignment.center,

                        decoration: BoxDecoration(
                          color: selectedIndex == index
                              ? HerafiColors.darkBlueColor
                              : AppList.herfaList[index].color,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            width: 0.5,
                            color: Color.lerp(
                              AppList.herfaList[index].color,
                              Colors.black,
                              0.3,
                            )!,
                          ),
                        ),
                        child: SvgPicture.asset(
                          fit: BoxFit.cover,
                          AppList.herfaList[index].imagePath,
                          colorFilter: selectedIndex == index
                              ? const ColorFilter.mode(
                                  HerafiColors.goldColor,
                                  BlendMode.srcIn,
                                )
                              : null,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    AppList.herfaList[index].name,
                    style: HerafiStyles.text14BoldBlack,
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
