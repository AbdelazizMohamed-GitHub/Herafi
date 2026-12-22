import 'package:flutter/material.dart';
import 'package:elBalad_app/core/app/constant/data/app_list.dart';
import 'package:elBalad_app/core/widget/custom_drop_down_form_field_widget.dart';
import 'package:elBalad_app/features/auth/presention/widget/custom_service_list.dart';

class CustomServiceProviderBody extends StatelessWidget {
  const CustomServiceProviderBody({
    super.key,
    required this.selectedSector,
    required this.onSectorChanged,
    required this.onCategoryChanged,
  });

  final Sector selectedSector;
  final ValueChanged<Sector> onSectorChanged;
  final ValueChanged<String?> onCategoryChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 50,
          child: CustomServiceList(
            selectedSector: selectedSector,
            onChanged: onSectorChanged,
          ),
        ),
        const SizedBox(height: 8),
        CustomDropdownFormField(
          key: ValueKey(selectedSector),
          categories: selectedSector.serviceCategories,
          onChanged: onCategoryChanged,
        ),
      ],
    );
  }
}
