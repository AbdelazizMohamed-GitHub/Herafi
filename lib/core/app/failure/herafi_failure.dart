class Failure {
  final String message;

  const Failure({required this.message});

  factory Failure.fromCode(String code) {
    switch (code) {
      case 'network-request-failed':
        return const Failure(message: 'لا يوجد اتصال بالإنترنت');

      case 'invalid-email':
        return const Failure(message: 'البريد الإلكتروني غير صالح');

      case 'user-disabled':
        return const Failure(message: 'تم تعطيل هذا الحساب');

      case 'user-not-found':
        return const Failure(message: 'لم يتم العثور على هذا الحساب');

      case 'wrong-password':
        return const Failure(message: 'كلمة المرور غير صحيحة');

      case 'email-already-in-use':
        return const Failure(message: 'هذا البريد الإلكتروني مستخدم بالفعل');

      case 'operation-not-allowed':
        return const Failure(message: 'طريقة تسجيل الدخول غير مفعّلة');

      case 'weak-password':
        return const Failure(message: 'كلمة المرور ضعيفة');

      case 'user-mismatch':
        return const Failure(message: 'بيانات الحساب لا تتطابق');

      case 'invalid-credential':
        return const Failure(message: 'تعذر التحقق من بيانات الحساب');

      case 'permission-denied':
        return const Failure(
          message: 'ليس لديك صلاحية لتنفيذ هذا الإجراء',
        );

      case 'not-found':
        return const Failure(message: 'لم يتم العثور على البيانات المطلوبة');

      case 'already-exists':
        return const Failure(message: 'هذا العنصر موجود بالفعل');

      case 'cancelled':
      case 'web-context-cancelled':
      case 'cancelled-popup-request':
      case 'popup-closed-by-user':
        return const GoogleSignInCancelledFailure();

      case 'deadline-exceeded':
        return const Failure(message: 'استغرق الطلب وقتًا طويلًا، حاول مرة أخرى');

      case 'resource-exhausted':
        return const Failure(message: 'تم تجاوز الحد المسموح، حاول لاحقًا');

      case 'unavailable':
        return const Failure(message: 'الخدمة غير متاحة حاليًا');

      case 'data-loss':
        return const Failure(message: 'حدث فقد في البيانات');

      case 'unauthenticated':
        return const Failure(message: 'لم يتم تسجيل الدخول');

      default:
        return const Failure(message: 'حدث خطأ أثناء تنفيذ الطلب');
    }
  }
}

class GoogleSignInCancelledFailure extends Failure {
  const GoogleSignInCancelledFailure()
    : super(message: 'تم إلغاء تسجيل الدخول باستخدام Google');
}
