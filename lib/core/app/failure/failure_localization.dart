import 'package:flutter/widgets.dart';
import 'package:herafi_app/core/app/failure/herafi_failure.dart';
import 'package:herafi_app/core/app/utils/l10n_extension.dart';

extension FailureLocalizationX on Failure {
  String localizedMessage(BuildContext context) {
    final l10n = context.l10n;
    return switch (code) {
      FailureCode.network => l10n.commonNoInternet,
      FailureCode.invalidEmail => l10n.failureInvalidEmail,
      FailureCode.userDisabled => l10n.failureUserDisabled,
      FailureCode.userNotFound => l10n.failureUserNotFound,
      FailureCode.wrongPassword => l10n.failureWrongPassword,
      FailureCode.emailAlreadyInUse => l10n.failureEmailAlreadyInUse,
      FailureCode.signInMethodDisabled => l10n.failureSignInMethodDisabled,
      FailureCode.weakPassword => l10n.failureWeakPassword,
      FailureCode.accountMismatch => l10n.failureAccountMismatch,
      FailureCode.accountVerification => l10n.failureAccountVerification,
      FailureCode.recentLoginRequired => l10n.failureRecentLoginRequired,
      FailureCode.permissionDenied => l10n.failurePermissionDenied,
      FailureCode.dataNotFound => l10n.failureDataNotFound,
      FailureCode.alreadyExists => l10n.failureAlreadyExists,
      FailureCode.timeout => l10n.failureTimeout,
      FailureCode.rateLimit => l10n.failureRateLimit,
      FailureCode.serviceUnavailable => l10n.failureServiceUnavailable,
      FailureCode.dataLoss => l10n.failureDataLoss,
      FailureCode.notAuthenticated => l10n.failureNotAuthenticated,
      FailureCode.googleSignInCancelled => l10n.failureGoogleCancelled,
      FailureCode.googleUserData => l10n.failureGoogleUserData,
      FailureCode.googleSignIn => l10n.failureGoogleSignIn,
      FailureCode.saveGoogleData => l10n.failureSaveGoogleData,
      FailureCode.saveUserData => l10n.failureSaveUserData,
      FailureCode.checkProfile => l10n.failureCheckProfile,
      FailureCode.signOut => l10n.failureSignOut,
      FailureCode.sessionExpired => l10n.signUpSessionExpired,
      FailureCode.saveProfile => l10n.failureSaveProfile,
      FailureCode.deleteAccount => l10n.failureDeleteAccount,
      FailureCode.accountAlreadyCreated => l10n.failureAccountAlreadyCreated,
      FailureCode.reviewIdentifiers => l10n.failureReviewIdentifiers,
      FailureCode.unknown => _unknownMessage(context),
    };
  }

  String _unknownMessage(BuildContext context) {
    final rawMessage = message?.trim();
    if (rawMessage == null || rawMessage.isEmpty) {
      return context.l10n.failureGeneric;
    }
    final errorCode = rawMessage.replaceFirst(
      RegExp(r'^(Exception|StateError):\s*'),
      '',
    );
    if (errorCode == 'not_authenticated') {
      return context.l10n.failureNotAuthenticated;
    }
    if (errorCode == 'profile_already_completed') {
      return context.l10n.failureAccountAlreadyCreated;
    }
    if (errorCode == 'google_user_mismatch' ||
        errorCode == 'profile_user_mismatch') {
      return context.l10n.failureAccountMismatch;
    }
    if (RegExp(r'[\u0600-\u06FF]').hasMatch(rawMessage)) {
      return context.l10n.failureGeneric;
    }
    return context.l10n.failureErrorDetails(rawMessage);
  }
}
