import 'package:flutter/material.dart';
import 'package:herafi_app/core/app/utils/l10n_extension.dart';

class CustomTextForm extends StatelessWidget {
  const CustomTextForm({
    super.key,
    this.pIcon,
    this.lines = 1,
    this.sIcon,
    required this.text,
    this.textController,
    this.obscureText = false,
    this.onChanged,
    required this.kType,
    this.validator,
    this.enabled = true,
    this.readOnly = false,
  });
  final IconData? pIcon;
  final Widget? sIcon;
  final String text;
  final TextEditingController? textController;
  final bool obscureText;
  final TextInputType kType;
  final int lines;
  final void Function(String)? onChanged;
  final String? Function(String?)? validator;
  final bool enabled;
  final bool readOnly;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      readOnly: readOnly,
      enabled: enabled,
      maxLines: lines,
      onChanged: onChanged,
      obscureText: obscureText,
      keyboardType: kType,
      validator:
          validator ??
          (value) {
            if (value == null || value.isEmpty) {
              return context.l10n.commonEnterField(text);
            }
            return null;
          },
      controller: textController,
      decoration: InputDecoration(
        prefixIcon: Icon(pIcon),
        suffixIcon: sIcon ?? const SizedBox(),
        hintText: text,
      ),
    );
  }
}
