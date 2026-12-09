import 'dart:typed_data';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:herafi_app/core/app/router/hearfi_routes.dart';
import 'package:herafi_app/core/app/theme/herafi_colors.dart';
import 'package:herafi_app/core/app/utils/l10n_extension.dart';
import 'package:herafi_app/core/widget/custom_snakbar_widget.dart';
import 'package:herafi_app/features/profile/presention/widget/add_review_bottom_sheet.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:url_launcher/url_launcher.dart';

class HerafiFunctions {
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

  static Future<void> openWhatsApp(String phoneNumber) async {
    final formattedNumber = formatEgyptPhone(phoneNumber);
    final Uri url = Uri.parse('https://wa.me/$formattedNumber');

    final bool launched = await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    );

    if (!launched) {
      throw Exception('Could not launch WhatsApp');
    }
  }

  static Future<Uint8List?> pickImageFromGallery(
    BuildContext context,
  ) async {
    final cropTitle = context.l10n.profileImageCropTitle;
    final ImagePicker picker = ImagePicker();

    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 60,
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
          toolbarColor: AppColors.darkBlueColor,
          toolbarWidgetColor: Colors.white,
          lockAspectRatio: true,
        ),
        IOSUiSettings(
          title: cropTitle,
          aspectRatioLockEnabled: true,
        ),
      ],
    );

    if (croppedImage == null) {
      return null;
    }

    return await croppedImage.readAsBytes();
  }
  static void openReviewSheet(BuildContext context,String herafiId) {
    final currentUser = FirebaseAuth.instance.currentUser;

    if (currentUser == null) {
      CustomSnackBarWidget.show(
        context,
        message: context.l10n.failureSignInToReview,
        type: SnackBarType.warning,
        onTap: () => context.push(HerafiRoutes.signIn),
        textButton: context.l10n.signInTitle,
      );
      return;
    }

    if (currentUser.uid ==herafiId ) {
      CustomSnackBarWidget.show(
        context,
        message: context.l10n.failureReviewOwnProfile,
        type: SnackBarType.warning,
      );
      return;
    }

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => AddReviewBottomSheet(herafiId: herafiId),
    );
  }
}
