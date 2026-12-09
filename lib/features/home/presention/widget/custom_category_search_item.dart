import 'package:flutter/material.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';
import 'package:herafi_app/core/app/utils/localized_labels.dart';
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
    final scheme = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: funcation,
      child: Container(
        padding: EdgeInsets.all(8),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: currentIndex == index ? scheme.primary : scheme.surface,
          border: Border.all(color: scheme.outline),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          category.localizedName(context),
          style: currentIndex == index
              ? HerafiStyles.text16BoldWhite.copyWith(color: scheme.onPrimary)
              : HerafiStyles.text16BlackBold,
        ),
      ),
    );
  }
}
