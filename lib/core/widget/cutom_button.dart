// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton( {this.buttonIcon,
    super.key,
    required this.onPressed,
    required this.text,
    required this.color,
    required this.textStyle,
    this.icon,
    this.iconColor = Colors.black,
  });
  final void Function()? onPressed;
  final String text;
  final Color color;
  final TextStyle textStyle;
  final IconData? icon;
  final Color? iconColor;
  final Widget? buttonIcon;
  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      minWidth: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12),
      onPressed: onPressed,
      color: color,
      disabledColor: color,
      disabledTextColor: textStyle.color,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(text, style: textStyle),
          SizedBox(width: 6),
          Icon(icon, color: iconColor),?buttonIcon
        ],
      ),
    );
  }
}
