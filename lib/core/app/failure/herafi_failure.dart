class Failure {
  final String message;

  const Failure({required this.message});

  factory Failure.fromCode(String code) {
    switch (code) {
      case 'network-request-failed':
      case 'no-internet':
        return const Failure(message: 'اتأكد من الاتصال بالإنترنت');

      case 'invalid-email':
        return const Failure(message: 'صيغة الإيميل غلط');

      case 'user-disabled':
        return const Failure(message: 'الحساب ده متوقف');

      case 'user-not-found':
        return const Failure(message: 'الحساب غير مسجل، اعمل حساب الأول');

      case 'wrong-password':
        return const Failure(message: 'الباسورد غلط');

      case 'invalid-credential':
        return const Failure(message: 'بيانات الدخول غلط');

      case 'email-already-in-use':
        return const Failure(message: 'الإيميل ده مسجل قبل كده');

      case 'operation-not-allowed':
        return const Failure(message: 'طريقة التسجيل دي مش متاحة حاليًا');

      case 'weak-password':
        return const Failure(message: 'الباسورد ضعيف');

      case 'user-mismatch':
      case 'google_user_mismatch':
      case 'profile_user_mismatch':
        return const Failure(message: 'الحساب مش مطابق للحساب الحالي');

      case 'requires-recent-login':
      case 'user-token-expired':
        return const Failure(message: 'سجل دخول تاني وبعدين حاول');

      case 'permission-denied':
        return const Failure(message: 'مش مسموحلك تعمل العملية دي');

      case 'not-found':
        return const Failure(message: 'البيانات مش موجودة');

      case 'already-exists':
        return const Failure(message: 'البيانات دي موجودة قبل كده');

      case 'cancelled':
      case 'google-sign-in-cancelled':
      case 'web-context-cancelled':
      case 'cancelled-popup-request':
      case 'popup-closed-by-user':
        return const GoogleSignInCancelledFailure();

      case 'google-sign-in-failed':
        return const Failure(message: 'فشل تسجيل الدخول بجوجل');

      case 'deadline-exceeded':
        return const Failure(message: 'العملية أخدت وقت طويل، حاول تاني');

      case 'resource-exhausted':
      case 'too-many-requests':
        return const Failure(message: 'محاولات كتير، استنى شوية');

      case 'unavailable':
        return const Failure(message: 'الخدمة مش متاحة حاليًا، حاول بعدين');

      case 'data-loss':
        return const Failure(message: 'حصل فقد في البيانات');

      case 'no-current-user':
      case 'unauthenticated':
      case 'not_authenticated':
        return const Failure(message: 'لازم تسجل دخول الأول');

      case 'profile_already_completed':
        return const Failure(message: 'الحساب متعمل بالفعل');

      default:
        return const Failure(message: 'حصلت مشكلة، حاول تاني');
    }
  }
}

class GoogleSignInCancelledFailure extends Failure {
  const GoogleSignInCancelledFailure()
      : super(message: 'تم إلغاء تسجيل الدخول');
}