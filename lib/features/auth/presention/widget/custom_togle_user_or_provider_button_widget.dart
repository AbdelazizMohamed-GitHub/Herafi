import 'package:flutter/material.dart';
import 'package:herafi_app/core/app/theme/app_colors.dart';

class CustomTogleUserOrProviderButtonWidget extends StatelessWidget {
  const CustomTogleUserOrProviderButtonWidget({
    super.key,
    required this.selectedRole,
    required this.onChanged,
  });

  final bool? selectedRole;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final isServiceProvider = selectedRole == true;
    final isCustomer = selectedRole == false;

    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: () => onChanged(true),
            style: OutlinedButton.styleFrom(
              backgroundColor: isServiceProvider
                  ? const Color(0xFFEFF5FF)
                  : const Color(0xFFF3F4F6),
              foregroundColor: isServiceProvider
                  ? AppColors.darkBlueColor
                  : const Color(0xFF6B7280),
              side: BorderSide(
                color: isServiceProvider
                    ? AppColors.darkBlueColor
                    : const Color(0xFFE5E7EB),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text('مقدم خدمة'),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: OutlinedButton(
            onPressed: () => onChanged(false),
            style: OutlinedButton.styleFrom(
              backgroundColor: isCustomer
                  ? const Color(0xFFEFF5FF)
                  : const Color(0xFFF3F4F6),
              foregroundColor: isCustomer
                  ? AppColors.darkBlueColor
                  : const Color(0xFF6B7280),
              side: BorderSide(
                color: isCustomer
                    ? AppColors.darkBlueColor
                    : const Color(0xFFE5E7EB),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text('عميل'),
          ),
        ),
      ],
    );
  }
}
