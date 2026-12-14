import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/core/app/router/hearfi_routes.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';
import 'package:herafi_app/core/loading/custom_image_loading.dart';
import 'package:herafi_app/core/widget/custom_herafi_jobtitle_widget.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

class CustomHerafiItemWidget extends StatelessWidget {
  const CustomHerafiItemWidget({super.key, required this.herafi});
  final ServiceProviderModel herafi;

  @override
  Widget build(BuildContext context) {
    final reviewCount = herafi.reviewsCount;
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
        context.push(HerafiRoutes.profile, extra: herafi);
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
                        imageUrl: herafi.imageUrl,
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
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            herafi.name,
                            style: HerafiStyles.text16Bold,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                          Spacer(),
                          const Icon(Icons.star, color: Colors.amber, size: 16),
                          const SizedBox(width: 4),
                          Text(
                            '${NumberFormat.decimalPattern(Localizations.localeOf(context).toString()).format(herafi.rating)} $reviewCountLabel',
                            style: HerafiStyles.text14Bold,
                          ),
                        ],
                      ),
                      CustomHerafiJobtitleWidget(
                        jobTitle: herafi.jobTitle ?? [],
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.location_on),
                              SizedBox(
                                width: 100,
                                child: Text(
                                  herafi.location?.trim().isNotEmpty == true
                                      ? herafi.location!
                                      : herafi.latitude != null &&
                                            herafi.longitude != null
                                      ? 'موقع على الخريطة'
                                      : 'لا يوجد عنوان',
                                  style: HerafiStyles.text12Bold,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            width: 80,
                            height: 40,

                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.primary,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: IconButton(
                              onPressed: () {
                                final Uri phoneUrl = Uri.parse(
                                  'tel:${herafi.phoneNumber}',
                                );

                                launchUrl(phoneUrl);
                              },
                              icon: Icon(
                                Icons.phone,
                                color: Theme.of(context).colorScheme.onPrimary,
                              ),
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
