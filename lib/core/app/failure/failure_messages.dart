// import 'package:herafi_app/core/app/failure/herafi_failure.dart';

// extension FailureMessageX on Failure {
//   String userMessage() {
//     return switch (code) {
//       FailureCode.network => 'لا يوجد اتصال بالإنترنت',
//       FailureCode.invalidEmail => 'البريد الإلكتروني غير صالح',
//       FailureCode.userDisabled => 'تم تعطيل هذا الحساب',
//       FailureCode.userNotFound => 'لم يتم العثور على هذا الحساب',
//       FailureCode.wrongPassword => 'كلمة المرور غير صحيحة',
//       FailureCode.emailAlreadyInUse => 'هذا البريد الإلكتروني مسجل بالفعل. إذا استخدمت Google، سجّل الدخول باستخدام Google',
//       FailureCode.signInMethodDisabled => 'طريقة تسجيل الدخول غير مفعّلة',
//       FailureCode.weakPassword => 'كلمة المرور ضعيفة',
//       FailureCode.accountMismatch => 'بيانات الحساب لا تتطابق',
//       FailureCode.accountVerification => 'تعذر التحقق من بيانات الحساب',
//       FailureCode.recentLoginRequired => 'لأسباب أمنية، سجّل الدخول مرة أخرى قبل حذف حسابك',
//       FailureCode.permissionDenied => 'ليس لديك صلاحية لتنفيذ هذا الإجراء',
//       FailureCode.dataNotFound => 'لم يتم العثور على البيانات المطلوبة',
//       FailureCode.alreadyExists => 'هذا العنصر موجود بالفعل',
//       FailureCode.timeout => 'استغرق الطلب وقتًا طويلًا، حاول مرة أخرى',
//       FailureCode.rateLimit => 'تم تجاوز الحد المسموح، حاول لاحقًا',
//       FailureCode.serviceUnavailable => 'الخدمة غير متاحة حاليًا',
//       FailureCode.dataLoss => 'حدث فقد في البيانات',
//       FailureCode.notAuthenticated => 'لم يتم تسجيل الدخول',
//       FailureCode.googleSignInCancelled => 'تم إلغاء تسجيل الدخول باستخدام Google',
//       FailureCode.googleUserData => 'تعذر الحصول على بيانات حساب Google',
//       FailureCode.googleSignIn => 'تعذر تسجيل الدخول باستخدام Google، حاول مرة أخرى',
//       FailureCode.saveGoogleData => 'تعذر حفظ بيانات Google',
//       FailureCode.saveUserData => 'تعذر حفظ بيانات حسابك',
//       FailureCode.checkProfile => 'تعذر التحقق من اكتمال الملف',
//       FailureCode.signOut => 'تعذر تسجيل الخروج',
//       FailureCode.sessionExpired => 'انتهت الجلسة، سجّل الدخول مرة أخرى',
//       FailureCode.saveProfile => 'تعذر حفظ الملف الشخصي',
//       FailureCode.deleteAccount => 'تعذر حذف الحساب',
//       FailureCode.accountAlreadyCreated => 'تم إنشاء الحساب من قبل',
//       FailureCode.reviewIdentifiers => 'تعذر التحقق من بيانات التقييم',
//       FailureCode.unknown => _unknownMessage(),
//     };
//   }

//   String _unknownMessage() {
//     final rawMessage = message?.trim();
//     if (rawMessage == null || rawMessage.isEmpty) {
//       return 'حدث خطأ أثناء تنفيذ الطلب';
//     }
//     final errorCode = rawMessage.replaceFirst(
//       RegExp(r'^(Exception|StateError):\s*'),
//       '',
//     );
//     if (errorCode == 'not_authenticated') {
//       return 'لم يتم تسجيل الدخول';
//     }
//     if (errorCode == 'profile_already_completed') {
//       return 'تم إنشاء الحساب من قبل';
//     }
//     if (errorCode == 'google_user_mismatch' ||
//         errorCode == 'profile_user_mismatch') {
//       return 'بيانات الحساب لا تتطابق';
//     }
//     if (RegExp(r'[\u0600-\u06FF]').hasMatch(rawMessage)) {
//       return 'حدث خطأ أثناء تنفيذ الطلب';
//     }
//     return 'حدث خطأ: $rawMessage';
//   }
// }
