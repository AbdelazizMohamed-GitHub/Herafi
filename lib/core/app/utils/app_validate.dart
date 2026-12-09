import 'package:herafi_app/l10n/app_localizations.dart';

class AppValidate {
  static String? name(String? value, AppLocalizations l10n) {
    final name = value?.trim() ?? '';
    if (name.isEmpty) {
      return l10n.commonNameRequired;
    }
    if (name.length < 3) {
      return l10n.validatorNameTooShort;
    }
    return null;
  }

  static String? email(String? value, AppLocalizations l10n) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return l10n.validatorEmailRequired;
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      return l10n.validatorEmailInvalid;
    }
    return null;
  }

  static String? password(String? value, AppLocalizations l10n) {
    final password = value ?? '';
    if (password.isEmpty) return l10n.validatorPasswordRequired;
    if (password.length < 8) return l10n.validatorPasswordTooShort;
    return null;
  }

  static String? confirmPassword(
    String? value,
    String password,
    AppLocalizations l10n,
  ) {
    if (value == null || value.isEmpty) {
      return l10n.validatorPasswordRequired;
    }
    if (value != password) return l10n.validatorPasswordsDoNotMatch;
    return null;
  }

  static String? phone(String? value, AppLocalizations l10n) {
    final phone = value?.trim().replaceAll(' ', '') ?? '';
    if (phone.isEmpty) {
      return l10n.commonPhoneRequired;
    }

    final normalizedPhone = phone.startsWith('+20')
        ? '0${phone.substring(3)}'
        : phone;
    if (!RegExp(r'^01[0125][0-9]{8}$').hasMatch(normalizedPhone)) {
      return l10n.validatorPhoneInvalid;
    }
    return null;
  }

  static String? location(String? value, AppLocalizations l10n) {
    final location = value?.trim() ?? '';
    if (location.isEmpty) {
      return l10n.commonLocationRequired;
    }
    if (location.length < 3) {
      return l10n.validatorLocationTooShort;
    }
    return null;
  }

  static String? job(String? value, AppLocalizations l10n) {
    if (value == null || value.trim().isEmpty) {
      return l10n.commonJobRequired;
    }
    return null;
  }
}
