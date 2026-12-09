import 'package:flutter/material.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/core/app/utils/l10n_extension.dart';
import 'package:herafi_app/features/profile/presention/widget/custom_profile_detail_tile.dart';
import 'package:herafi_app/features/profile/presention/widget/custom_profile_header_widget.dart';

import 'package:url_launcher/url_launcher.dart';

class CustomHerafiDataWidget extends StatelessWidget {
  const CustomHerafiDataWidget({super.key, required this.serviceProvider});

  final ServiceProviderModel serviceProvider;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomProfileHeaderWidget(serviceProvider: serviceProvider),
        const SizedBox(height: 16),
        CustomProfileDetailTileWidget(
          icon: Icons.phone,
          label: context.l10n.profilePhoneLabel,
          value: serviceProvider.phoneNumber,
          ontap: () {},
        ),
        serviceProvider.role != ServiceProviderRole.user
            ? CustomProfileDetailTileWidget(
                icon:
                    serviceProvider.latitude != null &&
                        serviceProvider.longitude != null
                    ? Icons.location_on
                    : Icons.location_off,
                label: context.l10n.profileLocationLabel,
                value: serviceProvider.location?.trim().isNotEmpty == true
                    ? serviceProvider.location!
                    : serviceProvider.latitude != null &&
                          serviceProvider.longitude != null
                    ? context.l10n.commonLocationSetOnMap
                    : context.l10n.commonNoAddress,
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
                            SnackBar(
                              content: Text(context.l10n.profileMapOpenFailed),
                            ),
                          );
                        }
                      },
              )
            : SizedBox(),
      ],
    );
  }
}
