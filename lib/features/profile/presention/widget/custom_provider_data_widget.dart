import 'package:flutter/material.dart';
import 'package:elbalad_app/core/app/model/service_provider_model.dart';
import 'package:elbalad_app/core/app/constant/data/app_list.dart';
import 'package:elbalad_app/core/app/utils/app_functions.dart';
import 'package:elbalad_app/features/profile/presention/widget/custom_profile_detail_tile.dart';
import 'package:elbalad_app/features/profile/presention/widget/custom_profile_header_widget.dart';

import 'package:url_launcher/url_launcher.dart';

class CustomProviderDataWidget extends StatelessWidget {
  const CustomProviderDataWidget({super.key, required this.serviceProvider});

  final ServiceProviderModel serviceProvider;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomProfileHeaderWidget(serviceProvider: serviceProvider),
        const SizedBox(height: 16),
        CustomProfileDetailTileWidget(
          icon: Icons.person_2_outlined,
          label: 'نبذة عنك',
          value: serviceProvider.description?.trim().isEmpty == true
              ? "لا يوجد نبذة"
              : "${serviceProvider.description}",
          ontap: null,
        ),
        CustomProfileDetailTileWidget(
          icon: Icons.copy,
          label: 'رقم الهاتف',
          value: serviceProvider.phoneNumber,
          ontap: () => AppFunctions.copyText(serviceProvider.phoneNumber),
        ),
        serviceProvider.role != AccountType.client
            ? CustomProfileDetailTileWidget(
                icon:
                    serviceProvider.latitude != null &&
                        serviceProvider.longitude != null
                    ? Icons.location_on
                    : Icons.location_off,
                label: 'الموقع',
                value: serviceProvider.location?.trim().isNotEmpty == true
                    ? serviceProvider.location!
                    : serviceProvider.latitude != null &&
                          serviceProvider.longitude != null
                    ? 'تم تحديد الموقع على الخريطة'
                    : 'لا يوجد عنوان',
                ontap:
                    serviceProvider.latitude == null ||
                        serviceProvider.longitude == null
                    ? null
                    : () async {
                        final latitude = serviceProvider.latitude!;
                        final longitude = serviceProvider.longitude!;
                        final mapUrl = Uri.https('www.openstreetmap.org', '/', {
                          'mlat': '$latitude',
                          'mlon': '$longitude',
                        }).replace(fragment: 'map=16/$latitude/$longitude');

                        final opened = await launchUrl(
                          mapUrl,
                          mode: LaunchMode.externalApplication,
                        );

                        if (!opened && context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('تعذر فتح الخريطة')),
                          );
                        }
                      },
              )
            : SizedBox(),
      ],
    );
  }
}
