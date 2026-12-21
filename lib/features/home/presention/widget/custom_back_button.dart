import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomBackButton extends StatelessWidget {
  const CustomBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 12),
      child: IconButton(
        onPressed: () => context.pop(),
        padding: EdgeInsets.zero,
        icon: const Icon(Icons.arrow_back_ios, size: 24),
      ),
    );
  }
}
