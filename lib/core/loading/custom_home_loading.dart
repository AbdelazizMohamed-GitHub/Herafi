import 'package:flutter/material.dart';
import 'package:elbalad_app/core/app/model/service_provider_model.dart';
import 'package:elbalad_app/features/home/presention/widget/custom_provider_item_widget.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CustomHomeLoadingWidget extends StatelessWidget {
  const CustomHomeLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      ignoreContainers: true, // الكارت يفضل أبيض
      effect: const ShimmerEffect(
        baseColor: Color.fromARGB(255, 211, 206, 206),
        duration: Duration(milliseconds: 1200),
      ),
      child: IgnorePointer(
        // علشان الضغط ما يفتحش البروفايل
        child: ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 8,
          itemBuilder: (context, index) =>
              CustomProviderItemWidget(provider: ServiceProviderModel.fake()),
        ),
      ),
    );
  }
}
