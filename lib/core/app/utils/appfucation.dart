// core/app/utils/app_function.dart
import 'package:flutter/services.dart';
import 'package:herafi_app/core/app/model/service_category_model.dart';

class AppFunction {
  AppFunction._(); // منع الإنشاء

  // ───────────── Location ─────────────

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