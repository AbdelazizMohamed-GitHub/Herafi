import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:herafi_app/core/app/funcation/funcation.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/core/app/theme/herafi_colors.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';
import 'package:herafi_app/core/constant/assets/app_image.dart';
import 'package:herafi_app/core/loading/custom_image_loading.dart';
import 'package:herafi_app/core/widget/custom_herafi_jobtitle_widget.dart';
import 'package:herafi_app/features/profile/presention/widget/custom_profile_button.dart';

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
        color: AppColors.darkBlueColor,
        borderRadius: BorderRadius.only(
          bottomRight: Radius.circular(16),
          bottomLeft: Radius.circular(16),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 100,
            backgroundColor: scheme.surface,
            child: ClipOval(
              child: CustomImageLoading(
                imageUrl: serviceProvider.imageUrl,
                width: 195,
                height: 195,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(serviceProvider.name, style: HerafiStyles.text20White),
              const SizedBox(width: 4),
              if (serviceProvider.reviewsCount > 10 &&
                  serviceProvider.rating >= 4)
                Icon(Icons.verified, color: AppColors.goldColor, size: 20),
            ],
          ),

          if (serviceProvider.role != ServiceProviderRole.user)
            CustomHerafiJobtitleWidget(jobTitle: serviceProvider.jobTitle!),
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
                ' ( ${serviceProvider.reviewsCount} )',
                style: HerafiStyles.text16BoldWhite,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomProfileButton(
                buttonText: 'اتصال',
                buttonTextStyle: HerafiStyles.text20Black,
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
                buttonText: 'واتس',
                buttonTextStyle: HerafiStyles.text20White,
                buttonColor: AppColors.goldColor,
                buttonIcon: SvgPicture.asset(AppImage.whatsapp),
                onTap: () =>
                    HerafiFunctions.openWhatsApp(serviceProvider.phoneNumber),
              ),
            ],
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
