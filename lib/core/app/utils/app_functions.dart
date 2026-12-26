import 'dart:async';
import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:elbalad_app/core/app/model/service_category_model.dart';
import 'package:elbalad_app/core/app/model/service_provider_model.dart';
import 'package:elbalad_app/core/router/app_routes.dart';
import 'package:elbalad_app/core/app/theme/app_colors.dart';
import 'package:elbalad_app/core/widget/custom_password_dialog.dart';
import 'package:elbalad_app/core/widget/custom_snakbar_widget.dart';
import 'package:elbalad_app/features/profile/presention/widget/add_review_bottom_sheet.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

enum ExternalApplicationUrlType { phone, whats, gmail }

class AppFunctions {
  static Future<bool> showConfirmDialog(
    BuildContext context, {
    required String title,
    required String message,
    required String confirmText,
    bool isDestructive = false,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(
              confirmText,
              style: isDestructive
                  ? TextStyle(color: Theme.of(dialogContext).colorScheme.error)
                  : null,
            ),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  static Future<String?> showPasswordDialog(
    BuildContext context, {
    required String message,
  }) {
    return showDialog<String>(
      context: context,
      builder: (_) => CustomPasswordDialog(message: message),
    );
  }

  static Future<bool> hasInternetConnection() async {
    try {
      final result = await InternetAddress.lookup(
        'example.com',
      ).timeout(const Duration(seconds: 5));
      return result.isNotEmpty && result.first.rawAddress.isNotEmpty;
    } on SocketException {
      return false;
    } on TimeoutException {
      return false;
    }
  }

  static Future<void> openUrlFromExternalApplication({
    required BuildContext context,
    required String url,
    required ExternalApplicationUrlType type,
  }) async {
    try {
      final value = url.trim();

      final uri = switch (type) {
        ExternalApplicationUrlType.phone => Uri(scheme: 'tel', path: value),
        ExternalApplicationUrlType.whats => Uri.parse(
          'https://wa.me/${formatEgyptPhone(value)}',
        ),
        ExternalApplicationUrlType.gmail => Uri(scheme: 'mailto', path: value),
      };

      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (!launched && context.mounted) {
        CustomSnackBarWidget.showToast(
          message: 'تعذر فتح الرابط',
          type: SnackBarType.warning,
        );
      }
    } catch (e) {
      CustomSnackBarWidget.showToast(
        message: 'تعذر فتح الرابط',
        type: SnackBarType.error,
      );
    }
  }

  static const _playLink =
      'https://play.google.com/store/apps/details?id=com.yourcompany.elBald';
  static const _isPublished = false;

  static Future<void> shareProvider({
    required ServiceProviderModel provider,
  }) async {
    final text = StringBuffer()
      ..writeln('مقدم الخدمة: ${provider.name}')
      ..writeln('رقم الهاتف: ${provider.phoneNumber}')
      ..write('التخصص: ${provider.jobTitle?.toList().join(' - ') ?? ''}');

    if (_isPublished) {
      text
        ..writeln('\n')
        ..writeln('حمّل تطبيق حرفي من هنا:')
        ..write(_playLink);
    }

    await SharePlus.instance.share(ShareParams(text: text.toString()));
  }

  static final RegExp phoneRegex = RegExp(r'^01[0125][0-9]{8}$');

  static String formatEgyptPhone(String phone) {
    phone = phone.trim().replaceAll(' ', '');

    // Already E.164
    if (phone.startsWith('+20')) {
      return phone;
    }

    // Remove Egyptian local 0
    if (phone.startsWith('0')) {
      phone = phone.substring(1);
    }

    return '+20$phone';
  }

  static String? extractStoragePath(String url, {required String bucket}) {
    final segments = Uri.parse(url).pathSegments;
    final bucketIndex = segments.indexOf(bucket);

    if (bucketIndex == -1 || bucketIndex + 1 >= segments.length) {
      return null;
    }

    // كل اللي بعد اسم الـ bucket هو المسار جوا الـ storage
    return segments.sublist(bucketIndex + 1).join('/');
  }

  static Future<Uint8List?> pickImageFromGallery(BuildContext context) async {
    final cropTitle = 'قص الصورة';
    final ImagePicker picker = ImagePicker();

    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 40,
    );

    if (image == null) {
      return null;
    }

    final CroppedFile? croppedImage = await ImageCropper().cropImage(
      sourcePath: image.path,
      aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: cropTitle,
          toolbarColor: AppColors.primaryColor,
          toolbarWidgetColor: Colors.white,
          lockAspectRatio: true,
        ),
        IOSUiSettings(title: cropTitle, aspectRatioLockEnabled: true),
      ],
    );

    if (croppedImage == null) {
      return null;
    }

    return await croppedImage.readAsBytes();
  }

  static void openReviewSheet(BuildContext context, String providerId) {
    final currentUser = FirebaseAuth.instance.currentUser;

    if (currentUser == null) {
      CustomSnackBarWidget.show(
        context,
        message: 'سجّل الدخول لإضافة تقييم',
        type: SnackBarType.warning,
        onTap: () => context.push(AppRoutes.signIn),
        textButton: 'تسجيل الدخول',
      );
      return;
    }

    if (currentUser.uid == providerId) {
      CustomSnackBarWidget.show(
        context,
        message: 'لا يمكنك تقييم ملفك الشخصي',
        type: SnackBarType.warning,
      );
      return;
    }

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => AddReviewBottomSheet(providerId: providerId),
    );
  }

  static bool isValidLocation(double? lat, double? lng) {
    return lat != null &&
        lng != null &&
        lat.isFinite &&
        lng.isFinite &&
        lat >= -90 &&
        lat <= 90 &&
        lng >= -180 &&
        lng <= 180;
  }

  // ───────────── Jobs ─────────────

  /// يرجع الوظيفة لو موجودة في الكاتيجوري، وإلا null
  static String? validJobOrNull(
    String? job,
    List<ServiceCategoryModel> categories,
  ) {
    if (job == null) return null;
    return categories.any((c) => c.name == job) ? job : null;
  }

  /// يرجع رسالة خطأ لو فيه مشكلة، أو null لو تمام
  static String? validateJobs({String? job1, String? job2}) {
    if (job1 == null || job1.trim().isEmpty) {
      return 'الرجاء اختيار الحرفة الأولى';
    }
    if (job2 != null && job2 == job1) {
      return 'يجب أن تكون الحرفتان مختلفتين';
    }
    return null;
  }

  // ───────────── Phone / WhatsApp ─────────────

  /// يحول 01153019984 → 201153019984
  static String toWhatsAppDigits(String phone) {
    var digits = phone.replaceAll(RegExp(r'\D'), '');
    if (digits.startsWith('00')) digits = digits.substring(2);
    if (digits.startsWith('0')) digits = digits.substring(1);
    if (!digits.startsWith('20') && digits.length == 10) {
      digits = '20$digits';
    }
    return digits;
  }

  static Uri whatsappUri(String phone, {String? text}) {
    final digits = toWhatsAppDigits(phone);
    final query = text != null ? '?text=${Uri.encodeComponent(text)}' : '';
    return Uri.parse('https://wa.me/$digits$query');
  }

  static Uri callUri(String phone) => Uri.parse('tel:$phone');

  static Future<void> copyText(String value) async {
    await Clipboard.setData(ClipboardData(text: value));
    await HapticFeedback.lightImpact();
  }
}
