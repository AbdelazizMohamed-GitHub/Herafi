import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:herafi_app/core/app/theme/herafi_colors.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';

enum SnackBarType { success, error, warning }

class CustomSnackBarWidget {
  static Future<bool?> showToast({
    required String message,
    SnackBarType type = SnackBarType.warning,
  }) {
    return Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: _backgroundColor(type),
      textColor: Colors.white,
    );
  }

  static void show(
    BuildContext context, {
    required String message,
    void Function()? onTap,
    textButton = '',
    SnackBarType type = SnackBarType.warning,
  }) {
    final messenger = ScaffoldMessenger.of(context);

    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(16),
          duration: const Duration(seconds: 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          backgroundColor: _snackBarBackgroundColor(type, context),
          content: Row(
            children: [
              Icon(_icon(type), color: _foregroundColor(type, context)),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  message,
                  style: TextStyle(
                    color: _foregroundColor(type, context),
                    fontSize: 16,
                  ),
                ),
              ),
              TextButton(
                onPressed: onTap,
                child: Text(textButton, style: HerafiStyles.text14BoldGold),
              ),
            ],
          ),
        ),
      );
  }

  static Color _snackBarBackgroundColor(
    SnackBarType type,
    BuildContext context,
  ) {
    switch (type) {
      case SnackBarType.success:
        return Colors.green;
      case SnackBarType.error:
        return Theme.of(context).colorScheme.error;
      case SnackBarType.warning:
        return Theme.of(context).snackBarTheme.backgroundColor!;
    }
  }

  static Color _foregroundColor(SnackBarType type, BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    switch (type) {
      case SnackBarType.success:
        return Colors.white;
      case SnackBarType.error:
        return scheme.onError;
      case SnackBarType.warning:
        return scheme.brightness == Brightness.light
            ? Colors.white
            : AppColors.darkBlueColor;
    }
  }

  static Color _backgroundColor(SnackBarType type) {
    switch (type) {
      case SnackBarType.success:
        return Colors.green;
      case SnackBarType.error:
        return Colors.red;
      case SnackBarType.warning:
        return AppColors.darkBlueColor;
    }
  }

  static IconData _icon(SnackBarType type) {
    switch (type) {
      case SnackBarType.success:
        return Icons.check_circle;
      case SnackBarType.error:
        return Icons.error;
      case SnackBarType.warning:
        return Icons.warning;
    }
  }
}

void customSnackbarloadingwidget({
  required BuildContext context,
  required String message,
}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      backgroundColor: Theme.of(context).snackBarTheme.backgroundColor,
      content: Row(
        children: [
          const CircularProgressIndicator(color: AppColors.goldColor),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: Theme.of(context).snackBarTheme.contentTextStyle,
            ),
          ),
        ],
      ),
    ),
  );
}
