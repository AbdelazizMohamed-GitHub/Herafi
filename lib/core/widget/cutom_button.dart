import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.onPressed,
    required this.text,
    required this.color,
    required this.textStyle,
    this.icon,
    this.iconColor = Colors.black,
    this.buttonIcon,
    this.isLoading = false,
  });

  final VoidCallback? onPressed;
  final String text;
  final Color color;
  final TextStyle textStyle;
  final IconData? icon;
  final Color? iconColor;
  final Widget? buttonIcon;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      minWidth: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12),
      // null = الزرار يتعطل أثناء التحميل
      onPressed: isLoading ? null : onPressed,
      color: color,
      disabledColor: color.withValues(alpha: 0.7),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (isLoading) ...[
            SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: textStyle.color ?? Colors.white,
              ),
            ),
            const SizedBox(width: 10),
          ],
          Text(text, style: textStyle),
          if (!isLoading) ...[
            if (icon != null) ...[
              const SizedBox(width: 6),
              Icon(icon, color: iconColor),
            ],
            if (buttonIcon != null) ...[
              const SizedBox(width: 6),
              buttonIcon!,
            ],
          ],
        ],
      ),
    );
  }
}