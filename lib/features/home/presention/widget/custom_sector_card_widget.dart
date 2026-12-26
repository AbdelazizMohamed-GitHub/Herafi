import 'package:elbalad_app/core/app/constant/data/app_list.dart';
import 'package:elbalad_app/core/app/theme/app_style.dart';
import 'package:elbalad_app/core/router/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomSectorCardWidget extends StatelessWidget {
  const CustomSectorCardWidget({super.key, required this.sector});

  final Sector sector;

  @override
  Widget build(BuildContext context) {
    final info = AppList.serviceList[sector.index];
    final count = sector.serviceCategories.length - 1; // من غير "الكل"
    final countLabel = count >= 3 && count <= 10
        ? '$count تخصصات'
        : '$count تخصص';
    final radius = BorderRadius.circular(24);

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.white,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => context.push(AppRoutes.sector, extra: sector),
          child: Column(
            children: [
              AspectRatio(
                aspectRatio: 8 / 3,
                child: Ink.image(
                  image: AssetImage(info.coverImage!),
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(info.name, style: AppStyles.text20Bold),
                          const SizedBox(height: 2),
                          Text(countLabel, style: AppStyles.text12Bold),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
