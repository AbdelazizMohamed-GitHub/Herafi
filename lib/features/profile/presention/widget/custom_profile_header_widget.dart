import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:elbalad_app/core/app/utils/app_functions.dart';
import 'package:elbalad_app/core/app/model/service_provider_model.dart';
import 'package:elbalad_app/core/app/theme/app_colors.dart';
import 'package:elbalad_app/core/app/theme/app_style.dart';
import 'package:elbalad_app/core/app/constant/assets/app_image.dart';
import 'package:elbalad_app/core/app/constant/data/app_list.dart';
import 'package:elbalad_app/core/loading/custom_image_loading.dart';
import 'package:elbalad_app/core/router/app_router.dart';
import 'package:elbalad_app/core/router/app_routes.dart';
import 'package:elbalad_app/core/widget/custom_provider_jobtitle_widget.dart';
import 'package:elbalad_app/features/profile/presention/widget/custom_profile_button.dart';

import 'package:url_launcher/url_launcher.dart';

class CustomProfileHeaderWidget extends StatelessWidget {
  const CustomProfileHeaderWidget({super.key, required this.serviceProvider});

  final ServiceProviderModel serviceProvider;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.only(
          bottomRight: Radius.circular(16),
          bottomLeft: Radius.circular(16),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: () {
              final imageUrl = serviceProvider.imageUrl;

              if (imageUrl != null && imageUrl.trim().isNotEmpty) {
                context.push(
                  AppRoutes.imageViewer,
                  extra: ImageViewerArgs(
                    imageUrl: imageUrl,
                    heroTag: 'profile-image-${serviceProvider.id}',
                  ),
                );
              }
            },
            child: Hero(
              tag: 'profile-image-${serviceProvider.id}',
              child: CircleAvatar(
                backgroundColor: Colors.white,
                radius: 90,
                child: ClipOval(
                  child: CustomImageLoading(
                    imageUrl: serviceProvider.imageUrl,
                    width: 175,
                    height: 175,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(serviceProvider.name, style: AppStyles.text20RegularWhite),
              const SizedBox(width: 4),
              if (serviceProvider.reviewsCount > 10 &&
                  serviceProvider.rating >= 4)
                Icon(Icons.verified, color: AppColors.secondaryColor, size: 20),
            ],
          ),

          serviceProvider.role != AccountType.client
              ? Column(
                  children: [
                    CustomProviderJobtitleWidget(
                      jobTitle: serviceProvider.jobTitle!,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        RatingBar.icon(
                          Icons.star_rounded,
                          color: Colors.amber,
                          unratedColor: Colors.white,

                          initialRating: serviceProvider.rating,
                          itemSize: 20,
                          allowHalfRating: true,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          serviceProvider.reviewsCount == 0
                              ? 'لا توجد تقييمات'
                              : serviceProvider.reviewsCount == 1
                              ? 'تقييم واحد'
                              : serviceProvider.reviewsCount == 2
                              ? 'تقييمان'
                              : serviceProvider.reviewsCount % 100 >= 3 &&
                                    serviceProvider.reviewsCount % 100 <= 10
                              ? '${serviceProvider.reviewsCount} تقييمات'
                              : serviceProvider.reviewsCount % 100 >= 11 &&
                                    serviceProvider.reviewsCount % 100 <= 99
                              ? '${serviceProvider.reviewsCount} تقييمًا'
                              : '${serviceProvider.reviewsCount} تقييم',
                          style: AppStyles.text16BoldWhite,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomProfileButton(
                          buttonText: 'اتصال',
                          buttonTextStyle: AppStyles.text20Bold,
                          buttonColor: scheme.surface,
                          buttonIcon: const Icon(Icons.phone),
                          onTap: () {
                            final phoneUrl = Uri.parse(
                              'tel:${serviceProvider.phoneNumber}',
                            );
                            launchUrl(phoneUrl);
                          },
                        ),
                        const SizedBox(width: 12),
                        CustomProfileButton(
                          buttonText: 'واتساب',
                          buttonTextStyle: AppStyles.text20RegularWhite,
                          buttonColor: AppColors.secondaryColor,
                          buttonIcon: SvgPicture.asset(AppImage.whatsapp),
                          onTap: () =>
                              serviceProvider.whatsappNumber != null &&
                                  serviceProvider.whatsappNumber?.isNotEmpty ==
                                      true
                              ? AppFunctions.openUrlFromExternalApplication(
                                  context: context,
                                  url: serviceProvider.whatsappNumber
                                      .toString(),
                                  type: ExternalApplicationUrlType.whats,
                                )
                              : AppFunctions.openUrlFromExternalApplication(
                                  context: context,
                                  url: serviceProvider.phoneNumber.toString(),
                                  type: ExternalApplicationUrlType.whats,
                                ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24),
                  ],
                )
              : SizedBox(height: 24),
        ],
      ),
    );
  }
}
