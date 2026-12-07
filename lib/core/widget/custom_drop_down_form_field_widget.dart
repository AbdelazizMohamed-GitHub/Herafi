// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';
import 'package:herafi_app/core/constant/data/app_list.dart';

class CustomDropdownFormField extends StatefulWidget {
  const CustomDropdownFormField({
    super.key,
    this.onChanged,
    this.validator,
    this.initialValue,
  });
  final Function(String?)? onChanged;
  final String Function(String?)? validator;
  final String? initialValue;

  @override
  State<CustomDropdownFormField> createState() =>
      _CustomDropdownFormFieldState();
}

class _CustomDropdownFormFieldState extends State<CustomDropdownFormField> {
  late String? selectedHerafa;
  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: widget.initialValue,
      decoration: InputDecoration(
        fillColor: Colors.white,
        filled: true,
        hintText: "اختر تخصصك",
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      items: AppList.herafiList.skip(1).map((harfa) {
        return DropdownMenuItem<String>(
          value: harfa.name,
          child: Text(harfa.name),
        );
      }).toList(),
      onChanged: (value) {
        setState(() {
          selectedHerafa = value;
        });
        widget.onChanged?.call(value);
      },
      validator:
          widget.validator ??
          (value) {
            if (value == null || value.isEmpty) {
              return 'الرجاء إدخال التخصص';
            }
            return null;
          },
    );
  }
}
