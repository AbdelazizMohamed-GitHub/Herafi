class AppFailure {
  final String message;
  final bool isNoInternet;

  const AppFailure({required this.message, this.isNoInternet = false});

  factory AppFailure.fromCode(String code) {
    switch (code) {
      case 'network-request-failed':
      case 'no-internet':
        return const AppFailure(
          message: 'اتأكد من الاتصال بالإنترنت',
          isNoInternet: true,
        );
      case 'invalid-email':
        return const AppFailure(message: 'صيغة الإيميل غلط');

      case 'user-disabled':
        return const AppFailure(message: 'الحساب ده متوقف');

      case 'user-not-found':
        return const AppFailure(message: 'الحساب غير مسجل، اعمل حساب الأول');

      case 'wrong-password':
        return const AppFailure(message: 'الباسورد غلط');

      case 'invalid-credential':
        return const AppFailure(message: 'بيانات الدخول غلط');

      case 'email-already-in-use':
        return const AppFailure(message: 'الإيميل ده مسجل قبل كده');

      case 'operation-not-allowed':
        return const AppFailure(message: 'طريقة التسجيل دي مش متاحة حاليًا');

      case 'weak-password':
        return const AppFailure(message: 'الباسورد ضعيف');

      case 'user-mismatch':
      case 'google_user_mismatch':
      case 'profile_user_mismatch':
        return const AppFailure(message: 'الحساب مش مطابق للحساب الحالي');

      case 'requires-recent-login':
      case 'user-token-expired':
        return const AppFailure(message: 'سجل دخول تاني وبعدين حاول');

      case 'permission-denied':
        return const AppFailure(message: 'مش مسموحلك تعمل العملية دي');

      case 'not-found':
        return const AppFailure(message: 'البيانات مش موجودة');

      case 'already-exists':
        return const AppFailure(message: 'البيانات دي موجودة قبل كده');

      case 'cancelled':
      case 'google-sign-in-cancelled':
      case 'web-context-cancelled':
      case 'cancelled-popup-request':
      case 'popup-closed-by-user':
        return const GoogleSignInCancelledFailure();

      case 'google-sign-in-failed':
        return const AppFailure(message: 'فشل تسجيل الدخول بجوجل');

      case 'deadline-exceeded':
        return const AppFailure(message: 'العملية أخدت وقت طويل، حاول تاني');

      case 'resource-exhausted':
      case 'too-many-requests':
        return const AppFailure(message: 'محاولات كتير، استنى شوية');

      case 'unavailable':
        return const AppFailure(message: 'الخدمة مش متاحة حاليًا، حاول بعدين');

      case 'data-loss':
        return const AppFailure(message: 'حصل فقد في البيانات');

      case 'no-current-user':
      case 'unauthenticated':
      case 'not_authenticated':
        return const AppFailure(message: 'لازم تسجل دخول الأول');

      case 'profile_already_completed':
        return const AppFailure(message: 'الحساب متعمل بالفعل');

      default:
        return const AppFailure(message: 'حصلت مشكلة، حاول تاني');
    }
  }
}

class GoogleSignInCancelledFailure extends AppFailure {
  const GoogleSignInCancelledFailure()
    : super(message: 'تم إلغاء تسجيل الدخول');
}
