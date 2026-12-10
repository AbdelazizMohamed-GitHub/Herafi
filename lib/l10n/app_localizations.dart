import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In ar, this message translates to:
  /// **'حرفي'**
  String get appTitle;

  /// No description provided for @brandName.
  ///
  /// In ar, this message translates to:
  /// **'حرفي'**
  String get brandName;

  /// No description provided for @commonCancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get commonCancel;

  /// No description provided for @commonDelete.
  ///
  /// In ar, this message translates to:
  /// **'حذف'**
  String get commonDelete;

  /// No description provided for @commonSettings.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات'**
  String get commonSettings;

  /// No description provided for @commonRetry.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get commonRetry;

  /// No description provided for @commonConfirm.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد'**
  String get commonConfirm;

  /// No description provided for @commonSave.
  ///
  /// In ar, this message translates to:
  /// **'حفظ'**
  String get commonSave;

  /// No description provided for @commonLoading.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ التحميل...'**
  String get commonLoading;

  /// No description provided for @commonAll.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get commonAll;

  /// No description provided for @commonNoAddress.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد عنوان'**
  String get commonNoAddress;

  /// No description provided for @commonNoData.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد بيانات'**
  String get commonNoData;

  /// No description provided for @commonNoResults.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد نتائج مطابقة للبحث'**
  String get commonNoResults;

  /// No description provided for @commonNoProvidersInCategory.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد {sector} في هذا التصنيف'**
  String commonNoProvidersInCategory(String sector);

  /// No description provided for @commonLocationOnMap.
  ///
  /// In ar, this message translates to:
  /// **'موقع على الخريطة'**
  String get commonLocationOnMap;

  /// No description provided for @commonLocationSetOnMap.
  ///
  /// In ar, this message translates to:
  /// **'تم تحديد الموقع على الخريطة'**
  String get commonLocationSetOnMap;

  /// No description provided for @commonNameRequired.
  ///
  /// In ar, this message translates to:
  /// **'الرجاء إدخال الاسم'**
  String get commonNameRequired;

  /// No description provided for @commonPhoneRequired.
  ///
  /// In ar, this message translates to:
  /// **'الرجاء إدخال رقم الهاتف'**
  String get commonPhoneRequired;

  /// No description provided for @commonLocationRequired.
  ///
  /// In ar, this message translates to:
  /// **'الرجاء إدخال الموقع'**
  String get commonLocationRequired;

  /// No description provided for @commonJobRequired.
  ///
  /// In ar, this message translates to:
  /// **'الرجاء اختيار الحرفة'**
  String get commonJobRequired;

  /// No description provided for @commonEnterField.
  ///
  /// In ar, this message translates to:
  /// **'الرجاء إدخال {field}'**
  String commonEnterField(String field);

  /// No description provided for @commonSearchFieldHint.
  ///
  /// In ar, this message translates to:
  /// **'البحث عن {category}'**
  String commonSearchFieldHint(String category);

  /// No description provided for @commonSearchQueryRequired.
  ///
  /// In ar, this message translates to:
  /// **'الرجاء إدخال نص للبحث'**
  String get commonSearchQueryRequired;

  /// No description provided for @commonNoInternet.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد اتصال بالإنترنت'**
  String get commonNoInternet;

  /// No description provided for @failureInvalidEmail.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني غير صالح'**
  String get failureInvalidEmail;

  /// No description provided for @failureUserDisabled.
  ///
  /// In ar, this message translates to:
  /// **'تم تعطيل هذا الحساب'**
  String get failureUserDisabled;

  /// No description provided for @failureUserNotFound.
  ///
  /// In ar, this message translates to:
  /// **'لم يتم العثور على هذا الحساب'**
  String get failureUserNotFound;

  /// No description provided for @failureWrongPassword.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور غير صحيحة'**
  String get failureWrongPassword;

  /// No description provided for @failureEmailAlreadyInUse.
  ///
  /// In ar, this message translates to:
  /// **'هذا البريد الإلكتروني مسجل بالفعل. إذا استخدمت Google، سجّل الدخول باستخدام Google'**
  String get failureEmailAlreadyInUse;

  /// No description provided for @failureSaveUserData.
  ///
  /// In ar, this message translates to:
  /// **'تعذر حفظ بيانات حسابك'**
  String get failureSaveUserData;

  /// No description provided for @failureSignInMethodDisabled.
  ///
  /// In ar, this message translates to:
  /// **'طريقة تسجيل الدخول غير مفعّلة'**
  String get failureSignInMethodDisabled;

  /// No description provided for @failureWeakPassword.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور ضعيفة'**
  String get failureWeakPassword;

  /// No description provided for @failureAccountMismatch.
  ///
  /// In ar, this message translates to:
  /// **'بيانات الحساب لا تتطابق'**
  String get failureAccountMismatch;

  /// No description provided for @failureAccountVerification.
  ///
  /// In ar, this message translates to:
  /// **'تعذر التحقق من بيانات الحساب'**
  String get failureAccountVerification;

  /// No description provided for @failureRecentLoginRequired.
  ///
  /// In ar, this message translates to:
  /// **'لأسباب أمنية، سجّل الدخول مرة أخرى قبل حذف حسابك'**
  String get failureRecentLoginRequired;

  /// No description provided for @failurePermissionDenied.
  ///
  /// In ar, this message translates to:
  /// **'ليس لديك صلاحية لتنفيذ هذا الإجراء'**
  String get failurePermissionDenied;

  /// No description provided for @failureDataNotFound.
  ///
  /// In ar, this message translates to:
  /// **'لم يتم العثور على البيانات المطلوبة'**
  String get failureDataNotFound;

  /// No description provided for @failureAlreadyExists.
  ///
  /// In ar, this message translates to:
  /// **'هذا العنصر موجود بالفعل'**
  String get failureAlreadyExists;

  /// No description provided for @failureTimeout.
  ///
  /// In ar, this message translates to:
  /// **'استغرق الطلب وقتًا طويلًا، حاول مرة أخرى'**
  String get failureTimeout;

  /// No description provided for @failureRateLimit.
  ///
  /// In ar, this message translates to:
  /// **'تم تجاوز الحد المسموح، حاول لاحقًا'**
  String get failureRateLimit;

  /// No description provided for @failureServiceUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'الخدمة غير متاحة حاليًا'**
  String get failureServiceUnavailable;

  /// No description provided for @failureDataLoss.
  ///
  /// In ar, this message translates to:
  /// **'حدث فقد في البيانات'**
  String get failureDataLoss;

  /// No description provided for @failureNotAuthenticated.
  ///
  /// In ar, this message translates to:
  /// **'لم يتم تسجيل الدخول'**
  String get failureNotAuthenticated;

  /// No description provided for @failureGeneric.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ أثناء تنفيذ الطلب'**
  String get failureGeneric;

  /// No description provided for @failureGoogleCancelled.
  ///
  /// In ar, this message translates to:
  /// **'تم إلغاء تسجيل الدخول باستخدام Google'**
  String get failureGoogleCancelled;

  /// No description provided for @failureErrorDetails.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ: {message}'**
  String failureErrorDetails(String message);

  /// No description provided for @failureGoogleUserData.
  ///
  /// In ar, this message translates to:
  /// **'تعذر الحصول على بيانات حساب Google'**
  String get failureGoogleUserData;

  /// No description provided for @failureGoogleSignIn.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تسجيل الدخول باستخدام Google، حاول مرة أخرى'**
  String get failureGoogleSignIn;

  /// No description provided for @failureSaveGoogleData.
  ///
  /// In ar, this message translates to:
  /// **'تعذر حفظ بيانات Google'**
  String get failureSaveGoogleData;

  /// No description provided for @failureCheckProfile.
  ///
  /// In ar, this message translates to:
  /// **'تعذر التحقق من اكتمال الملف'**
  String get failureCheckProfile;

  /// No description provided for @failureSignOut.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تسجيل الخروج'**
  String get failureSignOut;

  /// No description provided for @failureSessionExpired.
  ///
  /// In ar, this message translates to:
  /// **'انتهت الجلسة، سجّل الدخول مرة أخرى'**
  String get failureSessionExpired;

  /// No description provided for @failureSaveProfile.
  ///
  /// In ar, this message translates to:
  /// **'تعذر حفظ الملف الشخصي'**
  String get failureSaveProfile;

  /// No description provided for @failureDeleteAccount.
  ///
  /// In ar, this message translates to:
  /// **'تعذر حذف الحساب'**
  String get failureDeleteAccount;

  /// No description provided for @failureAccountAlreadyCreated.
  ///
  /// In ar, this message translates to:
  /// **'تم إنشاء الحساب من قبل'**
  String get failureAccountAlreadyCreated;

  /// No description provided for @failureReviewIdentifiers.
  ///
  /// In ar, this message translates to:
  /// **'تعذر التحقق من بيانات التقييم'**
  String get failureReviewIdentifiers;

  /// No description provided for @failureSignInToReview.
  ///
  /// In ar, this message translates to:
  /// **'سجّل الدخول لإضافة تقييم'**
  String get failureSignInToReview;

  /// No description provided for @failureReviewOwnProfile.
  ///
  /// In ar, this message translates to:
  /// **'لا يمكنك تقييم ملفك الشخصي'**
  String get failureReviewOwnProfile;

  /// No description provided for @failureLocationServiceDisabled.
  ///
  /// In ar, this message translates to:
  /// **'فعّل خدمة الموقع على جهازك ثم حاول مرة أخرى'**
  String get failureLocationServiceDisabled;

  /// No description provided for @failureLocationPermission.
  ///
  /// In ar, this message translates to:
  /// **'اسمح بالوصول للموقع لاستخدام موقعك الحالي'**
  String get failureLocationPermission;

  /// No description provided for @failureLocationPermissionPermanentlyDenied.
  ///
  /// In ar, this message translates to:
  /// **'إذن الموقع مرفوض. فعّله من إعدادات التطبيق'**
  String get failureLocationPermissionPermanentlyDenied;

  /// No description provided for @failureLocationTimeout.
  ///
  /// In ar, this message translates to:
  /// **'انتهت مهلة تحديد موقعك. حاول مرة أخرى'**
  String get failureLocationTimeout;

  /// No description provided for @failureLocationUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تحديد موقعك الحالي'**
  String get failureLocationUnavailable;

  /// No description provided for @validatorNameTooShort.
  ///
  /// In ar, this message translates to:
  /// **'يجب أن يحتوي الاسم على 3 أحرف على الأقل'**
  String get validatorNameTooShort;

  /// No description provided for @validatorEmailRequired.
  ///
  /// In ar, this message translates to:
  /// **'الرجاء إدخال البريد الإلكتروني'**
  String get validatorEmailRequired;

  /// No description provided for @validatorEmailInvalid.
  ///
  /// In ar, this message translates to:
  /// **'أدخل بريدًا إلكترونيًا صحيحًا'**
  String get validatorEmailInvalid;

  /// No description provided for @validatorPasswordRequired.
  ///
  /// In ar, this message translates to:
  /// **'الرجاء إدخال كلمة المرور'**
  String get validatorPasswordRequired;

  /// No description provided for @validatorPasswordTooShort.
  ///
  /// In ar, this message translates to:
  /// **'يجب أن تتكون كلمة المرور من 8 أحرف على الأقل'**
  String get validatorPasswordTooShort;

  /// No description provided for @validatorPasswordsDoNotMatch.
  ///
  /// In ar, this message translates to:
  /// **'كلمتا المرور غير متطابقتين'**
  String get validatorPasswordsDoNotMatch;

  /// No description provided for @validatorPhoneInvalid.
  ///
  /// In ar, this message translates to:
  /// **'أدخل رقم هاتف مصري صحيح'**
  String get validatorPhoneInvalid;

  /// No description provided for @validatorLocationTooShort.
  ///
  /// In ar, this message translates to:
  /// **'يجب أن يحتوي الموقع على 3 أحرف على الأقل'**
  String get validatorLocationTooShort;

  /// No description provided for @signInTitle.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get signInTitle;

  /// No description provided for @signInWithGoogle.
  ///
  /// In ar, this message translates to:
  /// **'سجّل الدخول باستخدام Google'**
  String get signInWithGoogle;

  /// No description provided for @signInGoogleContinue.
  ///
  /// In ar, this message translates to:
  /// **'المتابعة باستخدام Google'**
  String get signInGoogleContinue;

  /// No description provided for @signInLoading.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ تسجيل الدخول...'**
  String get signInLoading;

  /// No description provided for @signInEmailLabel.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني'**
  String get signInEmailLabel;

  /// No description provided for @signInEmailHint.
  ///
  /// In ar, this message translates to:
  /// **'أدخل بريدك الإلكتروني'**
  String get signInEmailHint;

  /// No description provided for @signInPasswordLabel.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور'**
  String get signInPasswordLabel;

  /// No description provided for @signInPasswordHint.
  ///
  /// In ar, this message translates to:
  /// **'أدخل كلمة المرور'**
  String get signInPasswordHint;

  /// No description provided for @signInEmailSubmit.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get signInEmailSubmit;

  /// No description provided for @signInEmailSubmitting.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ تسجيل الدخول...'**
  String get signInEmailSubmitting;

  /// No description provided for @signInCreateAccountWithEmail.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب بالبريد الإلكتروني وكلمة المرور'**
  String get signInCreateAccountWithEmail;

  /// No description provided for @signUpTitle.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب'**
  String get signUpTitle;

  /// No description provided for @emailSignUpEmailLabel.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني'**
  String get emailSignUpEmailLabel;

  /// No description provided for @emailSignUpEmailHint.
  ///
  /// In ar, this message translates to:
  /// **'أدخل بريدك الإلكتروني'**
  String get emailSignUpEmailHint;

  /// No description provided for @emailSignUpPasswordLabel.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور'**
  String get emailSignUpPasswordLabel;

  /// No description provided for @emailSignUpPasswordHint.
  ///
  /// In ar, this message translates to:
  /// **'أنشئ كلمة مرور'**
  String get emailSignUpPasswordHint;

  /// No description provided for @emailSignUpConfirmPasswordLabel.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد كلمة المرور'**
  String get emailSignUpConfirmPasswordLabel;

  /// No description provided for @emailSignUpConfirmPasswordHint.
  ///
  /// In ar, this message translates to:
  /// **'أعد إدخال كلمة المرور'**
  String get emailSignUpConfirmPasswordHint;

  /// No description provided for @emailSignUpSubmit.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب'**
  String get emailSignUpSubmit;

  /// No description provided for @emailSignUpSubmitting.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ إنشاء الحساب...'**
  String get emailSignUpSubmitting;

  /// No description provided for @emailSignUpShowPassword.
  ///
  /// In ar, this message translates to:
  /// **'إظهار كلمة المرور'**
  String get emailSignUpShowPassword;

  /// No description provided for @emailSignUpHidePassword.
  ///
  /// In ar, this message translates to:
  /// **'إخفاء كلمة المرور'**
  String get emailSignUpHidePassword;

  /// No description provided for @emailSignUpAlreadyHaveAccount.
  ///
  /// In ar, this message translates to:
  /// **'لديك حساب بالفعل؟'**
  String get emailSignUpAlreadyHaveAccount;

  /// No description provided for @emailSignUpSignIn.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get emailSignUpSignIn;

  /// No description provided for @commonOr.
  ///
  /// In ar, this message translates to:
  /// **'أو'**
  String get commonOr;

  /// No description provided for @signUpNameLabel.
  ///
  /// In ar, this message translates to:
  /// **'الاسم'**
  String get signUpNameLabel;

  /// No description provided for @signUpNameHint.
  ///
  /// In ar, this message translates to:
  /// **'ادخل اسمك'**
  String get signUpNameHint;

  /// No description provided for @signUpCategoryLabel.
  ///
  /// In ar, this message translates to:
  /// **'الفئة'**
  String get signUpCategoryLabel;

  /// No description provided for @signUpCustomer.
  ///
  /// In ar, this message translates to:
  /// **'مستخدم'**
  String get signUpCustomer;

  /// No description provided for @signUpProvider.
  ///
  /// In ar, this message translates to:
  /// **'مقدم خدمة'**
  String get signUpProvider;

  /// No description provided for @signUpSpecialtyLabel.
  ///
  /// In ar, this message translates to:
  /// **'التخصص'**
  String get signUpSpecialtyLabel;

  /// No description provided for @signUpSpecialtyHint.
  ///
  /// In ar, this message translates to:
  /// **'اختر تخصصك'**
  String get signUpSpecialtyHint;

  /// No description provided for @signUpPhoneRequiredLabel.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف (مطلوب لمقدم الخدمة)'**
  String get signUpPhoneRequiredLabel;

  /// No description provided for @signUpPhoneOptionalLabel.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف (اختياري)'**
  String get signUpPhoneOptionalLabel;

  /// No description provided for @signUpPhoneHint.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف'**
  String get signUpPhoneHint;

  /// No description provided for @signUpChooseSpecialtyFirst.
  ///
  /// In ar, this message translates to:
  /// **'اختار التخصص أولاً'**
  String get signUpChooseSpecialtyFirst;

  /// No description provided for @signUpCreateAccount.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء الحساب'**
  String get signUpCreateAccount;

  /// No description provided for @signUpCreatingAccount.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ إنشاء الحساب...'**
  String get signUpCreatingAccount;

  /// No description provided for @signUpAlreadyHaveAccount.
  ///
  /// In ar, this message translates to:
  /// **'لديك حساب بالفعل؟'**
  String get signUpAlreadyHaveAccount;

  /// No description provided for @signUpGoToSignIn.
  ///
  /// In ar, this message translates to:
  /// **'سجّل الدخول'**
  String get signUpGoToSignIn;

  /// No description provided for @signUpSessionExpired.
  ///
  /// In ar, this message translates to:
  /// **'انتهت الجلسة، سجّل الدخول مرة أخرى'**
  String get signUpSessionExpired;

  /// No description provided for @signUpExitTitle.
  ///
  /// In ar, this message translates to:
  /// **'لم يكتمل إنشاء حسابك'**
  String get signUpExitTitle;

  /// No description provided for @signUpExitMessage.
  ///
  /// In ar, this message translates to:
  /// **'بياناتك لم تكتمل بعد. هل تريد المتابعة وإكمال التسجيل؟'**
  String get signUpExitMessage;

  /// No description provided for @signUpExitContinue.
  ///
  /// In ar, this message translates to:
  /// **'متابعة التسجيل'**
  String get signUpExitContinue;

  /// No description provided for @signUpExitCancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء وتسجيل الخروج'**
  String get signUpExitCancel;

  /// No description provided for @signUpCheckAuthFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذر التحقق من حالة تسجيل الدخول'**
  String get signUpCheckAuthFailed;

  /// No description provided for @signUpGenericError.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ، تأكد من الاتصال بالإنترنت'**
  String get signUpGenericError;

  /// No description provided for @homeTitle.
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get homeTitle;

  /// No description provided for @homeCategoriesTitle.
  ///
  /// In ar, this message translates to:
  /// **'التصنيفات'**
  String get homeCategoriesTitle;

  /// No description provided for @homeProviderLocationOnMap.
  ///
  /// In ar, this message translates to:
  /// **'موقع على الخريطة'**
  String get homeProviderLocationOnMap;

  /// No description provided for @searchResultsTitle.
  ///
  /// In ar, this message translates to:
  /// **'نتائج البحث'**
  String get searchResultsTitle;

  /// No description provided for @searchClearHistoryFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذر مسح سجل البحث'**
  String get searchClearHistoryFailed;

  /// No description provided for @searchSortNewest.
  ///
  /// In ar, this message translates to:
  /// **'الأحدث'**
  String get searchSortNewest;

  /// No description provided for @searchSortHighestRated.
  ///
  /// In ar, this message translates to:
  /// **'الأعلى تقييماً'**
  String get searchSortHighestRated;

  /// No description provided for @searchSortNearest.
  ///
  /// In ar, this message translates to:
  /// **'الأقرب'**
  String get searchSortNearest;

  /// No description provided for @searchLocationLoading.
  ///
  /// In ar, this message translates to:
  /// **'جاري تحديد موقعك...'**
  String get searchLocationLoading;

  /// No description provided for @searchHistoryTitle.
  ///
  /// In ar, this message translates to:
  /// **'آخر الحرفيين اللي زرتهم'**
  String get searchHistoryTitle;

  /// No description provided for @searchHistoryClear.
  ///
  /// In ar, this message translates to:
  /// **'مسح'**
  String get searchHistoryClear;

  /// No description provided for @searchHistoryLoadFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تحميل سجل البحث'**
  String get searchHistoryLoadFailed;

  /// No description provided for @searchStart.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ البحث'**
  String get searchStart;

  /// No description provided for @searchClearHistory.
  ///
  /// In ar, this message translates to:
  /// **'مسح سجل البحث'**
  String get searchClearHistory;

  /// No description provided for @searchNoMatchingResults.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد نتائج مطابقة للبحث'**
  String get searchNoMatchingResults;

  /// No description provided for @profileTitle.
  ///
  /// In ar, this message translates to:
  /// **'الملف الشخصي'**
  String get profileTitle;

  /// No description provided for @profileEditTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعديل الملف الشخصي'**
  String get profileEditTitle;

  /// No description provided for @profileSettingsTooltip.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات'**
  String get profileSettingsTooltip;

  /// No description provided for @profileDeleteDialogTitle.
  ///
  /// In ar, this message translates to:
  /// **'حذف الحساب'**
  String get profileDeleteDialogTitle;

  /// No description provided for @profileDeleteDialogMessage.
  ///
  /// In ar, this message translates to:
  /// **'سيتم حذف حسابك وبياناتك نهائياً، ولن تتمكن من استعادتها. هل أنت متأكد؟'**
  String get profileDeleteDialogMessage;

  /// No description provided for @profileDeleteConfirmationMessage.
  ///
  /// In ar, this message translates to:
  /// **'هيتم مسح حسابك وكل بياناتك نهائياً ومش هتقدر ترجعها. متأكد؟'**
  String get profileDeleteConfirmationMessage;

  /// No description provided for @profileEditButton.
  ///
  /// In ar, this message translates to:
  /// **'تعديل الملف الشخصي'**
  String get profileEditButton;

  /// No description provided for @profilePhoneLabel.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف'**
  String get profilePhoneLabel;

  /// No description provided for @profileLocationLabel.
  ///
  /// In ar, this message translates to:
  /// **'الموقع'**
  String get profileLocationLabel;

  /// No description provided for @profileLocationNotSet.
  ///
  /// In ar, this message translates to:
  /// **'تم تحديد الموقع على الخريطة'**
  String get profileLocationNotSet;

  /// No description provided for @profileMapOpenFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذر فتح الخريطة'**
  String get profileMapOpenFailed;

  /// No description provided for @profileCallButton.
  ///
  /// In ar, this message translates to:
  /// **'اتصال'**
  String get profileCallButton;

  /// No description provided for @profileWhatsAppButton.
  ///
  /// In ar, this message translates to:
  /// **'واتساب'**
  String get profileWhatsAppButton;

  /// No description provided for @profileRetryButton.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get profileRetryButton;

  /// No description provided for @profileReviewedButton.
  ///
  /// In ar, this message translates to:
  /// **'تم التقييم'**
  String get profileReviewedButton;

  /// No description provided for @profileAddReviewButton.
  ///
  /// In ar, this message translates to:
  /// **'أضف تقييم'**
  String get profileAddReviewButton;

  /// No description provided for @profileAddReviewTitle.
  ///
  /// In ar, this message translates to:
  /// **'أضف تقييمك'**
  String get profileAddReviewTitle;

  /// No description provided for @profileChooseRating.
  ///
  /// In ar, this message translates to:
  /// **'اختر عدد النجوم'**
  String get profileChooseRating;

  /// No description provided for @profileChooseRatingFirst.
  ///
  /// In ar, this message translates to:
  /// **'اختر عدد النجوم أولًا'**
  String get profileChooseRatingFirst;

  /// No description provided for @profileSubmitReview.
  ///
  /// In ar, this message translates to:
  /// **'إرسال التقييم'**
  String get profileSubmitReview;

  /// No description provided for @profileReviewCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{لا توجد تقييمات} one{تقييم واحد} two{تقييمان} few{# تقييمات} many{# تقييمًا} other{# تقييم}}'**
  String profileReviewCount(int count);

  /// No description provided for @profileSelectLocationTitle.
  ///
  /// In ar, this message translates to:
  /// **'حدد موقع الحرفي'**
  String get profileSelectLocationTitle;

  /// No description provided for @profileCurrentLocationTooltip.
  ///
  /// In ar, this message translates to:
  /// **'موقعي الحالي'**
  String get profileCurrentLocationTooltip;

  /// No description provided for @profileCurrentLocationButton.
  ///
  /// In ar, this message translates to:
  /// **'موقعي الحالي'**
  String get profileCurrentLocationButton;

  /// No description provided for @profileMapAttribution.
  ///
  /// In ar, this message translates to:
  /// **'© OpenStreetMap contributors'**
  String get profileMapAttribution;

  /// No description provided for @profileSelectWorkshopLocationHint.
  ///
  /// In ar, this message translates to:
  /// **'اضغط على الخريطة لتحديد موقع الورشة أو نطاق الخدمة'**
  String get profileSelectWorkshopLocationHint;

  /// No description provided for @profileChangeSelectedLocationHint.
  ///
  /// In ar, this message translates to:
  /// **'تم تحديد الموقع. حرّك الخريطة واضغط لتغييره.'**
  String get profileChangeSelectedLocationHint;

  /// No description provided for @profileConfirmLocation.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد الموقع'**
  String get profileConfirmLocation;

  /// No description provided for @profileEditName.
  ///
  /// In ar, this message translates to:
  /// **'تعديل الاسم'**
  String get profileEditName;

  /// No description provided for @profileEditLocation.
  ///
  /// In ar, this message translates to:
  /// **'تعديل الموقع'**
  String get profileEditLocation;

  /// No description provided for @profileChooseLocationOnMap.
  ///
  /// In ar, this message translates to:
  /// **'اختيار الموقع من الخريطة'**
  String get profileChooseLocationOnMap;

  /// No description provided for @profileSavingChanges.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ حفظ التعديلات...'**
  String get profileSavingChanges;

  /// No description provided for @profileSave.
  ///
  /// In ar, this message translates to:
  /// **'حفظ التعديلات'**
  String get profileSave;

  /// No description provided for @profileSaving.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ الحفظ...'**
  String get profileSaving;

  /// No description provided for @profileChooseFirstJob.
  ///
  /// In ar, this message translates to:
  /// **'الرجاء اختيار الحرفة الأولى'**
  String get profileChooseFirstJob;

  /// No description provided for @profileJobsMustDiffer.
  ///
  /// In ar, this message translates to:
  /// **'يجب أن تكون الحرفتان مختلفتين'**
  String get profileJobsMustDiffer;

  /// No description provided for @profileDeleteSecondJob.
  ///
  /// In ar, this message translates to:
  /// **'حذف المهنة الثانية'**
  String get profileDeleteSecondJob;

  /// No description provided for @profileImageNotSelected.
  ///
  /// In ar, this message translates to:
  /// **'لم يتم اختيار صورة'**
  String get profileImageNotSelected;

  /// No description provided for @profileImageCropTitle.
  ///
  /// In ar, this message translates to:
  /// **'قص الصورة'**
  String get profileImageCropTitle;

  /// No description provided for @profileTapToCall.
  ///
  /// In ar, this message translates to:
  /// **'اتصال'**
  String get profileTapToCall;

  /// No description provided for @profileTapToWhatsApp.
  ///
  /// In ar, this message translates to:
  /// **'واتساب'**
  String get profileTapToWhatsApp;

  /// No description provided for @settingsTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات'**
  String get settingsTitle;

  /// No description provided for @settingsLanguageLabel.
  ///
  /// In ar, this message translates to:
  /// **'اللغة'**
  String get settingsLanguageLabel;

  /// No description provided for @settingsThemeLabel.
  ///
  /// In ar, this message translates to:
  /// **'الثيم'**
  String get settingsThemeLabel;

  /// No description provided for @settingsThemeDarkCurrent.
  ///
  /// In ar, this message translates to:
  /// **'داكن (اضغط للتغيير)'**
  String get settingsThemeDarkCurrent;

  /// No description provided for @settingsThemeLightCurrent.
  ///
  /// In ar, this message translates to:
  /// **'فاتح (اضغط للتغيير)'**
  String get settingsThemeLightCurrent;

  /// No description provided for @settingsPrivacyLabel.
  ///
  /// In ar, this message translates to:
  /// **'الخصوصية'**
  String get settingsPrivacyLabel;

  /// No description provided for @settingsPrivacyDescription.
  ///
  /// In ar, this message translates to:
  /// **'سياسة الخصوصية وإعدادات الحساب'**
  String get settingsPrivacyDescription;

  /// No description provided for @settingsAppPreferences.
  ///
  /// In ar, this message translates to:
  /// **'تفضيلات التطبيق'**
  String get settingsAppPreferences;

  /// No description provided for @settingsAccountManagement.
  ///
  /// In ar, this message translates to:
  /// **'إدارة الحساب'**
  String get settingsAccountManagement;

  /// No description provided for @settingsLogout.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get settingsLogout;

  /// No description provided for @settingsDeleteAccount.
  ///
  /// In ar, this message translates to:
  /// **'حذف الحساب'**
  String get settingsDeleteAccount;

  /// No description provided for @settingsDeleteFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذر حذف الحساب، حاول مرة أخرى'**
  String get settingsDeleteFailed;

  /// No description provided for @settingsLanguageArabicName.
  ///
  /// In ar, this message translates to:
  /// **'العربية'**
  String get settingsLanguageArabicName;

  /// No description provided for @settingsLanguageEnglishName.
  ///
  /// In ar, this message translates to:
  /// **'English'**
  String get settingsLanguageEnglishName;

  /// No description provided for @welcomeGreeting.
  ///
  /// In ar, this message translates to:
  /// **'مرحبا بك في'**
  String get welcomeGreeting;

  /// No description provided for @welcomeChooseAccountType.
  ///
  /// In ar, this message translates to:
  /// **'أختر نوع حسابك للمتابعة'**
  String get welcomeChooseAccountType;

  /// No description provided for @welcomeCustomer.
  ///
  /// In ar, this message translates to:
  /// **'أنا عميل'**
  String get welcomeCustomer;

  /// No description provided for @welcomeProvider.
  ///
  /// In ar, this message translates to:
  /// **'أنا حرفي'**
  String get welcomeProvider;

  /// No description provided for @welcomeServiceDescription.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن حرفيين موثوقين للمهام المنزلية'**
  String get welcomeServiceDescription;

  /// No description provided for @welcomeChooseCustomer.
  ///
  /// In ar, this message translates to:
  /// **'اختر كعميل'**
  String get welcomeChooseCustomer;

  /// No description provided for @welcomeChooseProvider.
  ///
  /// In ar, this message translates to:
  /// **'اختر كحرفي'**
  String get welcomeChooseProvider;

  /// No description provided for @welcomeHaveAccount.
  ///
  /// In ar, this message translates to:
  /// **'هل لديك حساب؟'**
  String get welcomeHaveAccount;

  /// No description provided for @welcomeSignIn.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get welcomeSignIn;

  /// No description provided for @languageArabic.
  ///
  /// In ar, this message translates to:
  /// **'العربية'**
  String get languageArabic;

  /// No description provided for @languageEnglish.
  ///
  /// In ar, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @sectorCraftsmen.
  ///
  /// In ar, this message translates to:
  /// **'حرفيون'**
  String get sectorCraftsmen;

  /// No description provided for @sectorDoctors.
  ///
  /// In ar, this message translates to:
  /// **'أطباء'**
  String get sectorDoctors;

  /// No description provided for @sectorTransport.
  ///
  /// In ar, this message translates to:
  /// **'توصيل ونقل'**
  String get sectorTransport;

  /// No description provided for @categoryPlumbing.
  ///
  /// In ar, this message translates to:
  /// **'السباكة'**
  String get categoryPlumbing;

  /// No description provided for @categoryElectrical.
  ///
  /// In ar, this message translates to:
  /// **'الكهرباء'**
  String get categoryElectrical;

  /// No description provided for @categoryCarpentry.
  ///
  /// In ar, this message translates to:
  /// **'النجارة'**
  String get categoryCarpentry;

  /// No description provided for @categoryPainting.
  ///
  /// In ar, this message translates to:
  /// **'الدهانات'**
  String get categoryPainting;

  /// No description provided for @categoryAirConditioning.
  ///
  /// In ar, this message translates to:
  /// **'التكييف'**
  String get categoryAirConditioning;

  /// No description provided for @categoryGlass.
  ///
  /// In ar, this message translates to:
  /// **'الزجاج'**
  String get categoryGlass;

  /// No description provided for @categoryPlastering.
  ///
  /// In ar, this message translates to:
  /// **'المحارة'**
  String get categoryPlastering;

  /// No description provided for @categoryAluminum.
  ///
  /// In ar, this message translates to:
  /// **'الألوميتال'**
  String get categoryAluminum;

  /// No description provided for @categoryCeramics.
  ///
  /// In ar, this message translates to:
  /// **'السيراميك'**
  String get categoryCeramics;

  /// No description provided for @categoryGypsumBoard.
  ///
  /// In ar, this message translates to:
  /// **'جبس بورد'**
  String get categoryGypsumBoard;

  /// No description provided for @categoryPorcelain.
  ///
  /// In ar, this message translates to:
  /// **'البورسلين'**
  String get categoryPorcelain;

  /// No description provided for @categoryApplianceMaintenance.
  ///
  /// In ar, this message translates to:
  /// **'صيانة الأجهزة'**
  String get categoryApplianceMaintenance;

  /// No description provided for @categoryPharmacy.
  ///
  /// In ar, this message translates to:
  /// **'صيدلية'**
  String get categoryPharmacy;

  /// No description provided for @categoryGeneralMedicine.
  ///
  /// In ar, this message translates to:
  /// **'طب عام'**
  String get categoryGeneralMedicine;

  /// No description provided for @categoryDentistry.
  ///
  /// In ar, this message translates to:
  /// **'أسنان'**
  String get categoryDentistry;

  /// No description provided for @categoryPediatrics.
  ///
  /// In ar, this message translates to:
  /// **'أطفال'**
  String get categoryPediatrics;

  /// No description provided for @categoryOrthopedics.
  ///
  /// In ar, this message translates to:
  /// **'عظام'**
  String get categoryOrthopedics;

  /// No description provided for @categoryInternalMedicine.
  ///
  /// In ar, this message translates to:
  /// **'باطنة'**
  String get categoryInternalMedicine;

  /// No description provided for @categoryOphthalmology.
  ///
  /// In ar, this message translates to:
  /// **'عيون'**
  String get categoryOphthalmology;

  /// No description provided for @categoryCardiology.
  ///
  /// In ar, this message translates to:
  /// **'قلب وأوعية'**
  String get categoryCardiology;

  /// No description provided for @categoryEnt.
  ///
  /// In ar, this message translates to:
  /// **'أنف وأذن'**
  String get categoryEnt;

  /// No description provided for @categoryDermatology.
  ///
  /// In ar, this message translates to:
  /// **'جلدية'**
  String get categoryDermatology;

  /// No description provided for @categoryGynecology.
  ///
  /// In ar, this message translates to:
  /// **'نساء وتوليد'**
  String get categoryGynecology;

  /// No description provided for @categoryNeurology.
  ///
  /// In ar, this message translates to:
  /// **'مخ وأعصاب'**
  String get categoryNeurology;

  /// No description provided for @categoryLabTests.
  ///
  /// In ar, this message translates to:
  /// **'تحاليل'**
  String get categoryLabTests;

  /// No description provided for @categoryPhysicalTherapy.
  ///
  /// In ar, this message translates to:
  /// **'علاج طبيعي'**
  String get categoryPhysicalTherapy;

  /// No description provided for @categoryNutrition.
  ///
  /// In ar, this message translates to:
  /// **'تغذية'**
  String get categoryNutrition;

  /// No description provided for @categoryRadiology.
  ///
  /// In ar, this message translates to:
  /// **'أشعة'**
  String get categoryRadiology;

  /// No description provided for @categoryVaccinations.
  ///
  /// In ar, this message translates to:
  /// **'تطعيمات'**
  String get categoryVaccinations;

  /// No description provided for @categoryDelivery.
  ///
  /// In ar, this message translates to:
  /// **'دليفري'**
  String get categoryDelivery;

  /// No description provided for @categoryErrands.
  ///
  /// In ar, this message translates to:
  /// **'مشاوير'**
  String get categoryErrands;

  /// No description provided for @commonAnd.
  ///
  /// In ar, this message translates to:
  /// **'و'**
  String get commonAnd;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
