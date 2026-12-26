import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:elbalad_app/core/app/model/service_provider_model.dart';
import 'package:elbalad_app/core/app/theme/app_colors.dart';
import 'package:elbalad_app/core/app/utils/app_functions.dart';
import 'package:elbalad_app/core/router/app_routes.dart';
import 'package:elbalad_app/core/app/theme/app_style.dart';
import 'package:elbalad_app/core/loading/custom_image_loading.dart';
import 'package:elbalad_app/core/widget/custom_provider_jobtitle_widget.dart';
import 'package:intl/intl.dart';

class CustomProviderItemWidget extends StatelessWidget {
  const CustomProviderItemWidget({super.key, required this.provider});
  final ServiceProviderModel provider;

  @override
  Widget build(BuildContext context) {
    final reviewCount = provider.reviewsCount;
    final reviewCountLabel = reviewCount == 0
        ? 'لا توجد تقييمات'
        : reviewCount == 1
        ? 'تقييم واحد'
        : reviewCount == 2
        ? 'تقييمان'
        : reviewCount % 100 >= 3 && reviewCount % 100 <= 10
        ? '$reviewCount تقييمات'
        : reviewCount % 100 >= 11 && reviewCount % 100 <= 99
        ? '$reviewCount تقييمًا'
        : '$reviewCount تقييم';

    return GestureDetector(
      onTap: () {
        context.push(AppRoutes.profile, extra: provider);
      },
      child: AspectRatio(
        aspectRatio: 10 / 3,

        child: Card(
          margin: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                AspectRatio(
                  aspectRatio: 4 / 5,
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(width: 0.8),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: CustomImageLoading(
                        imageUrl: provider.imageUrl,
                        width: 120,
                        height: double.infinity,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            provider.name,
                            style: AppStyles.text16Bold,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                          Spacer(),
                          const Icon(Icons.star, color: Colors.amber, size: 16),
                          const SizedBox(width: 4),
                          Text(
                            '${NumberFormat.decimalPattern(Localizations.localeOf(context).toString()).format(provider.rating)} $reviewCountLabel',
                            style: AppStyles.text12Bold,
                          ),
                        ],
                      ),
                      CustomProviderJobtitleWidget(
                        jobTitle: provider.jobTitle ?? [],
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                provider.latitude != null &&
                                        provider.longitude != null
                                    ? Icons.location_on
                                    : Icons.location_off,
                              ),
                              SizedBox(
                                width: 100,
                                child: Text(
                                  provider.location?.trim().isNotEmpty == true
                                      ? provider.location!
                                      : provider.latitude != null &&
                                            provider.longitude != null
                                      ? 'موقع على الخريطة'
                                      : 'لا يوجد عنوان',
                                  style: AppStyles.text12Bold,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            width: 60,
                            height: 30,

                            decoration: BoxDecoration(
                              color: AppColors.primaryColor,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: IconButton(
                              padding: EdgeInsets.zero,
                              onPressed: () =>
                                  AppFunctions.openUrlFromExternalApplication(
                                    context: context,
                                    url: provider.phoneNumber,
                                    type: ExternalApplicationUrlType.phone,
                                  ),
                              icon: Icon(Icons.phone, color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
