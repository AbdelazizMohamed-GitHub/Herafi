import 'package:flutter/material.dart';
import 'package:herafi_app/core/app/theme/app_colors.dart';
import 'package:herafi_app/core/app/constant/data/app_list.dart';
import 'package:herafi_app/core/app/theme/app_style.dart';

class CustomServiceList extends StatelessWidget {
  const CustomServiceList({
    super.key,
    required this.selectedSector,
    required this.onChanged,
  });

  final Sector selectedSector;
  final ValueChanged<Sector> onChanged;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      itemBuilder: (context, index) {
        final sector = Sector.values[index];
        final service = AppList.serviceList[index];
        final isSelected = sector == selectedSector;

        return GestureDetector(
          onTap: () => onChanged(sector),
          child: Container(
            alignment: Alignment.center,
            margin: EdgeInsets.all(6),
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.darkBlueColor
                  : AppColors.lightPrimaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              service.name,
              style: AppStyles.text14Bold.copyWith(
                color: isSelected ? Colors.white : Colors.black,
              ),
            ),
          ),
        );
      },
      separatorBuilder: (context, index) {
        return SizedBox(width: 4);
      },
      itemCount: Sector.values.length,
    );
  }
}
