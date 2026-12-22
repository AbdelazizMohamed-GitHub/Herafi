// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';
import 'package:elBalad_app/core/app/model/service_category_model.dart';
import 'package:elBalad_app/core/app/constant/data/app_list.dart';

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
    final categoryOptions = categories ?? AppList.fanyList.skip(1).toList();

    return DropdownButtonFormField<String>(
      initialValue: initialValue,

      decoration: InputDecoration(hintText: 'اختر تخصصك'),
      items: categoryOptions.skip(1).map((category) {
        return DropdownMenuItem<String>(
          value: category.name,
          child: Text(category.name),
        );
      }).toList(),
      onChanged: onChanged,
      validator:
          validator ??
          (value) {
            if (value == null || value.isEmpty) {
              return 'الرجاء اختيار الحرفة';
            }
            return null;
          },
    );
  }
}
