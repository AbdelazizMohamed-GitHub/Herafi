import 'package:flutter/material.dart';
import 'package:herafi_app/core/app/theme/herafi_colors.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';
import 'package:herafi_app/core/app/model/service_category_model.dart';

class CustomCategorySearchItem extends StatelessWidget {
  const CustomCategorySearchItem({
    super.key,
    required this.category,
    required this.index,
    required this.funcation,
    required this.currentIndex,
  });
  final ServiceCategoryModel category;
  final int index;
  final VoidCallback funcation;
  final int? currentIndex;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: funcation,
      child: Container(
        padding: EdgeInsets.all(8),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: currentIndex == index
              ? HerafiColors.darkBlueColor
              : HerafiColors.background,
          border: Border.all(color: Colors.black),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          category.name,
          style: currentIndex == index
              ? HerafiStyles.text16BoldWhite
              : HerafiStyles.text16BlackBold,
        ),
      ),
    );
  }
}
