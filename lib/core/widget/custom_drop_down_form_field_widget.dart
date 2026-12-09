// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';
import 'package:herafi_app/core/app/model/service_category_model.dart';
import 'package:herafi_app/core/app/utils/l10n_extension.dart';
import 'package:herafi_app/core/app/utils/localized_labels.dart';
import 'package:herafi_app/core/constant/data/app_list.dart';

class CustomDropdownFormField extends StatelessWidget {
  const CustomDropdownFormField({
    super.key,
    this.onChanged,
    this.validator,
    this.initialValue,
    this.categories,
    this.enabled = true,
  });
  final Function(String?)? onChanged;
  final String Function(String?)? validator;
  final String? initialValue;
  final List<ServiceCategoryModel>? categories;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final categoryOptions = categories ?? AppList.herafiList.skip(1).toList();

    return DropdownButtonFormField<String>(
      initialValue: initialValue,

      decoration: InputDecoration(hintText: context.l10n.signUpSpecialtyHint),
      items: categoryOptions.map((category) {
        return DropdownMenuItem<String>(
          value: category.name,
          child: Text(category.localizedName(context)),
        );
      }).toList(),
      onChanged: onChanged,
      validator:
          validator ??
          (value) {
            if (value == null || value.isEmpty) {
              return context.l10n.commonJobRequired;
            }
            return null;
          },
    );
  }
}
