import 'package:flutter/material.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/features/profile/presention/widget/custom_profile_detail_tile.dart';
import 'package:herafi_app/features/profile/presention/widget/custom_profile_header_widget.dart';
import 'package:url_launcher/url_launcher.dart';

class CustomHerafiDataWidget extends StatelessWidget {
  const CustomHerafiDataWidget({super.key, required this.herafi});

  final ServiceProviderModel herafi;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          CustomProfileHeaderWidget(herafi: herafi),
          const SizedBox(height: 16),
          CustomProfileDetailTileWidget(
            icon: Icons.phone,
            label: 'رقم الهاتف',
            value: herafi.phoneNumber,
            ontap: () {},
          ),
          CustomProfileDetailTileWidget(
            icon: herafi.latitude != null && herafi.longitude != null
                ? (Icons.location_on)
                : Icons.location_off,
            label: 'الموقع',
            value: herafi.location?.trim().isNotEmpty == true
                ? herafi.location!
                : herafi.latitude != null && herafi.longitude != null
                ? 'تم تحديد الموقع على الخريطة'
                : 'لا يوجد عنوان',
            ontap: herafi.latitude == null || herafi.longitude == null
                ? null
                : () async {
                    final latitude = herafi.latitude!;
                    final longitude = herafi.longitude!;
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
                        const SnackBar(content: Text('تعذر فتح الخريطة')),
                      );
                    }
                  },
          ),
        ],
      ),
    );
  }
}
