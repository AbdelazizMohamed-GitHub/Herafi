enum FailureCode {
  network,
  invalidEmail,
  userDisabled,
  userNotFound,
  wrongPassword,
  emailAlreadyInUse,
  signInMethodDisabled,
  weakPassword,
  accountMismatch,
  accountVerification,
  recentLoginRequired,
  permissionDenied,
  dataNotFound,
  alreadyExists,
  timeout,
  rateLimit,
  serviceUnavailable,
  dataLoss,
  notAuthenticated,
  googleSignInCancelled,
  googleUserData,
  googleSignIn,
  saveGoogleData,
  saveUserData,
  checkProfile,
  signOut,
  sessionExpired,
  saveProfile,
  deleteAccount,
  accountAlreadyCreated,
  reviewIdentifiers,
  unknown,
}

class Failure {
  final FailureCode code;
  final String? message;

  const Failure({this.code = FailureCode.unknown, this.message});

  factory Failure.fromCode(String code) {
    switch (code) {
      case 'network-request-failed':
        return const Failure(code: FailureCode.network);

      case 'invalid-email':
        return const Failure(code: FailureCode.invalidEmail);

      case 'user-disabled':
        return const Failure(code: FailureCode.userDisabled);

      case 'user-not-found':
        return const Failure(code: FailureCode.userNotFound);

      case 'wrong-password':
        return const Failure(code: FailureCode.wrongPassword);

      case 'email-already-in-use':
        return const Failure(code: FailureCode.emailAlreadyInUse);

      case 'operation-not-allowed':
        return const Failure(code: FailureCode.signInMethodDisabled);

      case 'weak-password':
        return const Failure(code: FailureCode.weakPassword);

      case 'user-mismatch':
        return const Failure(code: FailureCode.accountMismatch);

      case 'invalid-credential':
        return const Failure(code: FailureCode.accountVerification);

      case 'requires-recent-login':
      case 'user-token-expired':
        return const Failure(code: FailureCode.recentLoginRequired);

      case 'permission-denied':
        return const Failure(code: FailureCode.permissionDenied);

      case 'not-found':
        return const Failure(code: FailureCode.dataNotFound);

      case 'already-exists':
        return const Failure(code: FailureCode.alreadyExists);

      case 'cancelled':
      case 'google-sign-in-cancelled':
      case 'web-context-cancelled':
      case 'cancelled-popup-request':
      case 'popup-closed-by-user':
        return const GoogleSignInCancelledFailure();

      case 'deadline-exceeded':
        return const Failure(code: FailureCode.timeout);

      case 'resource-exhausted':
      case 'too-many-requests':
        return const Failure(code: FailureCode.rateLimit);

      case 'unavailable':
        return const Failure(code: FailureCode.serviceUnavailable);

      case 'data-loss':
        return const Failure(code: FailureCode.dataLoss);

      case 'unauthenticated':
      case 'not_authenticated':
        return const Failure(code: FailureCode.notAuthenticated);

      case 'profile_already_completed':
        return const Failure(code: FailureCode.accountAlreadyCreated);

      case 'google_user_mismatch':
      case 'profile_user_mismatch':
        return const Failure(code: FailureCode.accountMismatch);

      case 'no-internet':
        return const Failure(code: FailureCode.network);

      default:
        return const Failure();
    }
  }
}

class GoogleSignInCancelledFailure extends Failure {
  const GoogleSignInCancelledFailure()
    : super(code: FailureCode.googleSignInCancelled);
}
