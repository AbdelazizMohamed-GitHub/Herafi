import 'package:flutter/material.dart';
import 'package:herafi_app/core/app/theme/app_colors.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';
import 'package:herafi_app/core/app/constant/assets/app_image.dart';

class CustomTogleButtonWidget extends StatefulWidget {
  const CustomTogleButtonWidget({super.key, required this.onChanged});
  final ValueChanged<bool> onChanged;
  @override
  State<CustomTogleButtonWidget> createState() =>
      _CustomTogleButtonWidgetState();
}

class _CustomTogleButtonWidgetState extends State<CustomTogleButtonWidget> {
  bool isGoogle = true;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            decoration: BoxDecoration(
              color: isGoogle
                  ? AppColors.darkBlueColor
                  : AppColors.lightOutline,
              borderRadius: BorderRadius.circular(12),
            ),
            child: TextButton.icon(
              onPressed: () => setState(() {
                isGoogle = true;
                widget.onChanged(isGoogle);
              }),
              label: Text(
                "جوجل",
                style: HerafiStyles.text14Bold.copyWith(
                  color: isGoogle ? Colors.white : Colors.black,
                ),
              ),
              icon: Image.asset(AppImage.google),
            ),
          ),
        ),

        Expanded(
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            decoration: BoxDecoration(
              color: isGoogle
                  ? AppColors.lightOutline
                  : AppColors.darkBlueColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: TextButton.icon(
              onPressed: () => setState(() {
                isGoogle = false;
                widget.onChanged(isGoogle);
              }),
              label: Text(
                "البريد و كلمة المرور",
                style: HerafiStyles.text14Bold.copyWith(
                  color: isGoogle ? Colors.black : Colors.white,
                ),
              ),
              icon: Icon(
                Icons.email_outlined,
                color: isGoogle ? Colors.black : Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
