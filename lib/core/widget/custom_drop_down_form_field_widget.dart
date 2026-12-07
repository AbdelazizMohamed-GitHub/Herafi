// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';
import 'package:herafi_app/core/app/model/service_category_model.dart';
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
  
      decoration: InputDecoration(
        fillColor: Colors.white,
        filled: true,
        hintText: "اختر تخصصك",
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      items: categoryOptions.map((category) {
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
              return 'الرجاء إدخال التخصص';
            }
            return null;
          },
    );
  }
}
