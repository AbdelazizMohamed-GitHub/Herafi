// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'حرفي';

  @override
  String get brandName => 'حرفي';

  @override
  String get commonCancel => 'إلغاء';

  @override
  String get commonDelete => 'حذف';

  @override
  String get commonSettings => 'الإعدادات';

  @override
  String get commonRetry => 'إعادة المحاولة';

  @override
  String get commonConfirm => 'تأكيد';

  @override
  String get commonSave => 'حفظ';

  @override
  String get commonLoading => 'جارٍ التحميل...';

  @override
  String get commonAll => 'الكل';

  @override
  String get commonNoAddress => 'لا يوجد عنوان';

  @override
  String get commonNoData => 'لا يوجد بيانات';

  @override
  String get commonNoResults => 'لا توجد نتائج مطابقة للبحث';

  @override
  String commonNoProvidersInCategory(String sector) {
    return 'لا يوجد $sector في هذا التصنيف';
  }

  @override
  String get commonLocationOnMap => 'موقع على الخريطة';

  @override
  String get commonLocationSetOnMap => 'تم تحديد الموقع على الخريطة';

  @override
  String get commonNameRequired => 'الرجاء إدخال الاسم';

  @override
  String get commonPhoneRequired => 'الرجاء إدخال رقم الهاتف';

  @override
  String get commonLocationRequired => 'الرجاء إدخال الموقع';

  @override
  String get commonJobRequired => 'الرجاء اختيار الحرفة';

  @override
  String commonEnterField(String field) {
    return 'الرجاء إدخال $field';
  }

  @override
  String commonSearchFieldHint(String category) {
    return 'البحث عن $category';
  }

  @override
  String get commonSearchQueryRequired => 'الرجاء إدخال نص للبحث';

  @override
  String get commonNoInternet => 'لا يوجد اتصال بالإنترنت';

  @override
  String get failureInvalidEmail => 'البريد الإلكتروني غير صالح';

  @override
  String get failureUserDisabled => 'تم تعطيل هذا الحساب';

  @override
  String get failureUserNotFound => 'لم يتم العثور على هذا الحساب';

  @override
  String get failureWrongPassword => 'كلمة المرور غير صحيحة';

  @override
  String get failureEmailAlreadyInUse =>
      'هذا البريد الإلكتروني مسجل بالفعل. إذا استخدمت Google، سجّل الدخول باستخدام Google';

  @override
  String get failureSaveUserData => 'تعذر حفظ بيانات حسابك';

  @override
  String get failureSignInMethodDisabled => 'طريقة تسجيل الدخول غير مفعّلة';

  @override
  String get failureWeakPassword => 'كلمة المرور ضعيفة';

  @override
  String get failureAccountMismatch => 'بيانات الحساب لا تتطابق';

  @override
  String get failureAccountVerification => 'تعذر التحقق من بيانات الحساب';

  @override
  String get failureRecentLoginRequired =>
      'لأسباب أمنية، سجّل الدخول مرة أخرى قبل حذف حسابك';

  @override
  String get failurePermissionDenied => 'ليس لديك صلاحية لتنفيذ هذا الإجراء';

  @override
  String get failureDataNotFound => 'لم يتم العثور على البيانات المطلوبة';

  @override
  String get failureAlreadyExists => 'هذا العنصر موجود بالفعل';

  @override
  String get failureTimeout => 'استغرق الطلب وقتًا طويلًا، حاول مرة أخرى';

  @override
  String get failureRateLimit => 'تم تجاوز الحد المسموح، حاول لاحقًا';

  @override
  String get failureServiceUnavailable => 'الخدمة غير متاحة حاليًا';

  @override
  String get failureDataLoss => 'حدث فقد في البيانات';

  @override
  String get failureNotAuthenticated => 'لم يتم تسجيل الدخول';

  @override
  String get failureGeneric => 'حدث خطأ أثناء تنفيذ الطلب';

  @override
  String get failureGoogleCancelled => 'تم إلغاء تسجيل الدخول باستخدام Google';

  @override
  String failureErrorDetails(String message) {
    return 'حدث خطأ: $message';
  }

  @override
  String get failureGoogleUserData => 'تعذر الحصول على بيانات حساب Google';

  @override
  String get failureGoogleSignIn =>
      'تعذر تسجيل الدخول باستخدام Google، حاول مرة أخرى';

  @override
  String get failureSaveGoogleData => 'تعذر حفظ بيانات Google';

  @override
  String get failureCheckProfile => 'تعذر التحقق من اكتمال الملف';

  @override
  String get failureSignOut => 'تعذر تسجيل الخروج';

  @override
  String get failureSessionExpired => 'انتهت الجلسة، سجّل الدخول مرة أخرى';

  @override
  String get failureSaveProfile => 'تعذر حفظ الملف الشخصي';

  @override
  String get failureDeleteAccount => 'تعذر حذف الحساب';

  @override
  String get failureAccountAlreadyCreated => 'تم إنشاء الحساب من قبل';

  @override
  String get failureReviewIdentifiers => 'تعذر التحقق من بيانات التقييم';

  @override
  String get failureSignInToReview => 'سجّل الدخول لإضافة تقييم';

  @override
  String get failureReviewOwnProfile => 'لا يمكنك تقييم ملفك الشخصي';

  @override
  String get failureLocationServiceDisabled =>
      'فعّل خدمة الموقع على جهازك ثم حاول مرة أخرى';

  @override
  String get failureLocationPermission =>
      'اسمح بالوصول للموقع لاستخدام موقعك الحالي';

  @override
  String get failureLocationPermissionPermanentlyDenied =>
      'إذن الموقع مرفوض. فعّله من إعدادات التطبيق';

  @override
  String get failureLocationTimeout => 'انتهت مهلة تحديد موقعك. حاول مرة أخرى';

  @override
  String get failureLocationUnavailable => 'تعذر تحديد موقعك الحالي';

  @override
  String get validatorNameTooShort => 'يجب أن يحتوي الاسم على 3 أحرف على الأقل';

  @override
  String get validatorEmailRequired => 'الرجاء إدخال البريد الإلكتروني';

  @override
  String get validatorEmailInvalid => 'أدخل بريدًا إلكترونيًا صحيحًا';

  @override
  String get validatorPasswordRequired => 'الرجاء إدخال كلمة المرور';

  @override
  String get validatorPasswordTooShort =>
      'يجب أن تتكون كلمة المرور من 8 أحرف على الأقل';

  @override
  String get validatorPasswordsDoNotMatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get validatorPhoneInvalid => 'أدخل رقم هاتف مصري صحيح';

  @override
  String get validatorLocationTooShort =>
      'يجب أن يحتوي الموقع على 3 أحرف على الأقل';

  @override
  String get signInTitle => 'تسجيل الدخول';

  @override
  String get signInWithGoogle => 'سجّل الدخول باستخدام Google';

  @override
  String get signInGoogleContinue => 'المتابعة باستخدام Google';

  @override
  String get signInLoading => 'جارٍ تسجيل الدخول...';

  @override
  String get signInEmailLabel => 'البريد الإلكتروني';

  @override
  String get signInEmailHint => 'أدخل بريدك الإلكتروني';

  @override
  String get signInPasswordLabel => 'كلمة المرور';

  @override
  String get signInPasswordHint => 'أدخل كلمة المرور';

  @override
  String get signInEmailSubmit => 'تسجيل الدخول';

  @override
  String get signInEmailSubmitting => 'جارٍ تسجيل الدخول...';

  @override
  String get signInCreateAccountWithEmail =>
      'إنشاء حساب بالبريد الإلكتروني وكلمة المرور';

  @override
  String get signUpTitle => 'إنشاء حساب';

  @override
  String get emailSignUpEmailLabel => 'البريد الإلكتروني';

  @override
  String get emailSignUpEmailHint => 'أدخل بريدك الإلكتروني';

  @override
  String get emailSignUpPasswordLabel => 'كلمة المرور';

  @override
  String get emailSignUpPasswordHint => 'أنشئ كلمة مرور';

  @override
  String get emailSignUpConfirmPasswordLabel => 'تأكيد كلمة المرور';

  @override
  String get emailSignUpConfirmPasswordHint => 'أعد إدخال كلمة المرور';

  @override
  String get emailSignUpSubmit => 'إنشاء حساب';

  @override
  String get emailSignUpSubmitting => 'جارٍ إنشاء الحساب...';

  @override
  String get emailSignUpShowPassword => 'إظهار كلمة المرور';

  @override
  String get emailSignUpHidePassword => 'إخفاء كلمة المرور';

  @override
  String get emailSignUpAlreadyHaveAccount => 'لديك حساب بالفعل؟';

  @override
  String get emailSignUpSignIn => 'تسجيل الدخول';

  @override
  String get commonOr => 'أو';

  @override
  String get signUpNameLabel => 'الاسم';

  @override
  String get signUpNameHint => 'ادخل اسمك';

  @override
  String get signUpCategoryLabel => 'الفئة';

  @override
  String get signUpCustomer => 'مستخدم';

  @override
  String get signUpProvider => 'مقدم خدمة';

  @override
  String get signUpSpecialtyLabel => 'التخصص';

  @override
  String get signUpSpecialtyHint => 'اختر تخصصك';

  @override
  String get signUpPhoneRequiredLabel => 'رقم الهاتف (مطلوب لمقدم الخدمة)';

  @override
  String get signUpPhoneOptionalLabel => 'رقم الهاتف (اختياري)';

  @override
  String get signUpPhoneHint => 'رقم الهاتف';

  @override
  String get signUpChooseSpecialtyFirst => 'اختار التخصص أولاً';

  @override
  String get signUpCreateAccount => 'إنشاء الحساب';

  @override
  String get signUpCreatingAccount => 'جارٍ إنشاء الحساب...';

  @override
  String get signUpAlreadyHaveAccount => 'لديك حساب بالفعل؟';

  @override
  String get signUpGoToSignIn => 'سجّل الدخول';

  @override
  String get signUpSessionExpired => 'انتهت الجلسة، سجّل الدخول مرة أخرى';

  @override
  String get signUpExitTitle => 'لم يكتمل إنشاء حسابك';

  @override
  String get signUpExitMessage =>
      'بياناتك لم تكتمل بعد. هل تريد المتابعة وإكمال التسجيل؟';

  @override
  String get signUpExitContinue => 'متابعة التسجيل';

  @override
  String get signUpExitCancel => 'إلغاء وتسجيل الخروج';

  @override
  String get signUpCheckAuthFailed => 'تعذر التحقق من حالة تسجيل الدخول';

  @override
  String get signUpGenericError => 'حدث خطأ، تأكد من الاتصال بالإنترنت';

  @override
  String get homeTitle => 'الرئيسية';

  @override
  String get homeCategoriesTitle => 'التصنيفات';

  @override
  String get homeProviderLocationOnMap => 'موقع على الخريطة';

  @override
  String get searchResultsTitle => 'نتائج البحث';

  @override
  String get searchClearHistoryFailed => 'تعذر مسح سجل البحث';

  @override
  String get searchSortNewest => 'الأحدث';

  @override
  String get searchSortHighestRated => 'الأعلى تقييماً';

  @override
  String get searchSortNearest => 'الأقرب';

  @override
  String get searchLocationLoading => 'جاري تحديد موقعك...';

  @override
  String get searchHistoryTitle => 'آخر الحرفيين اللي زرتهم';

  @override
  String get searchHistoryClear => 'مسح';

  @override
  String get searchHistoryLoadFailed => 'تعذر تحميل سجل البحث';

  @override
  String get searchStart => 'ابدأ البحث';

  @override
  String get searchClearHistory => 'مسح سجل البحث';

  @override
  String get searchNoMatchingResults => 'لا توجد نتائج مطابقة للبحث';

  @override
  String get profileTitle => 'الملف الشخصي';

  @override
  String get profileEditTitle => 'تعديل الملف الشخصي';

  @override
  String get profileSettingsTooltip => 'الإعدادات';

  @override
  String get profileDeleteDialogTitle => 'حذف الحساب';

  @override
  String get profileDeleteDialogMessage =>
      'سيتم حذف حسابك وبياناتك نهائياً، ولن تتمكن من استعادتها. هل أنت متأكد؟';

  @override
  String get profileDeleteConfirmationMessage =>
      'هيتم مسح حسابك وكل بياناتك نهائياً ومش هتقدر ترجعها. متأكد؟';

  @override
  String get profileEditButton => 'تعديل الملف الشخصي';

  @override
  String get profilePhoneLabel => 'رقم الهاتف';

  @override
  String get profileLocationLabel => 'الموقع';

  @override
  String get profileLocationNotSet => 'تم تحديد الموقع على الخريطة';

  @override
  String get profileMapOpenFailed => 'تعذر فتح الخريطة';

  @override
  String get profileCallButton => 'اتصال';

  @override
  String get profileWhatsAppButton => 'واتساب';

  @override
  String get profileRetryButton => 'إعادة المحاولة';

  @override
  String get profileReviewedButton => 'تم التقييم';

  @override
  String get profileAddReviewButton => 'أضف تقييم';

  @override
  String get profileAddReviewTitle => 'أضف تقييمك';

  @override
  String get profileChooseRating => 'اختر عدد النجوم';

  @override
  String get profileChooseRatingFirst => 'اختر عدد النجوم أولًا';

  @override
  String get profileSubmitReview => 'إرسال التقييم';

  @override
  String profileReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# تقييم',
      many: '# تقييمًا',
      few: '# تقييمات',
      two: 'تقييمان',
      one: 'تقييم واحد',
      zero: 'لا توجد تقييمات',
    );
    return '$_temp0';
  }

  @override
  String get profileSelectLocationTitle => 'حدد موقع الحرفي';

  @override
  String get profileCurrentLocationTooltip => 'موقعي الحالي';

  @override
  String get profileCurrentLocationButton => 'موقعي الحالي';

  @override
  String get profileMapAttribution => '© OpenStreetMap contributors';

  @override
  String get profileSelectWorkshopLocationHint =>
      'اضغط على الخريطة لتحديد موقع الورشة أو نطاق الخدمة';

  @override
  String get profileChangeSelectedLocationHint =>
      'تم تحديد الموقع. حرّك الخريطة واضغط لتغييره.';

  @override
  String get profileConfirmLocation => 'تأكيد الموقع';

  @override
  String get profileEditName => 'تعديل الاسم';

  @override
  String get profileEditLocation => 'تعديل الموقع';

  @override
  String get profileChooseLocationOnMap => 'اختيار الموقع من الخريطة';

  @override
  String get profileSavingChanges => 'جارٍ حفظ التعديلات...';

  @override
  String get profileSave => 'حفظ التعديلات';

  @override
  String get profileSaving => 'جارٍ الحفظ...';

  @override
  String get profileChooseFirstJob => 'الرجاء اختيار الحرفة الأولى';

  @override
  String get profileJobsMustDiffer => 'يجب أن تكون الحرفتان مختلفتين';

  @override
  String get profileDeleteSecondJob => 'حذف المهنة الثانية';

  @override
  String get profileImageNotSelected => 'لم يتم اختيار صورة';

  @override
  String get profileImageCropTitle => 'قص الصورة';

  @override
  String get profileTapToCall => 'اتصال';

  @override
  String get profileTapToWhatsApp => 'واتساب';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsLanguageLabel => 'اللغة';

  @override
  String get settingsThemeLabel => 'الثيم';

  @override
  String get settingsThemeDarkCurrent => 'داكن (اضغط للتغيير)';

  @override
  String get settingsThemeLightCurrent => 'فاتح (اضغط للتغيير)';

  @override
  String get settingsPrivacyLabel => 'الخصوصية';

  @override
  String get settingsPrivacyDescription => 'سياسة الخصوصية وإعدادات الحساب';

  @override
  String get settingsAppPreferences => 'تفضيلات التطبيق';

  @override
  String get settingsAccountManagement => 'إدارة الحساب';

  @override
  String get settingsLogout => 'تسجيل الخروج';

  @override
  String get settingsDeleteAccount => 'حذف الحساب';

  @override
  String get settingsDeleteFailed => 'تعذر حذف الحساب، حاول مرة أخرى';

  @override
  String get settingsLanguageArabicName => 'العربية';

  @override
  String get settingsLanguageEnglishName => 'English';

  @override
  String get welcomeGreeting => 'مرحبا بك في';

  @override
  String get welcomeChooseAccountType => 'أختر نوع حسابك للمتابعة';

  @override
  String get welcomeCustomer => 'أنا عميل';

  @override
  String get welcomeProvider => 'أنا حرفي';

  @override
  String get welcomeServiceDescription =>
      'ابحث عن حرفيين موثوقين للمهام المنزلية';

  @override
  String get welcomeChooseCustomer => 'اختر كعميل';

  @override
  String get welcomeChooseProvider => 'اختر كحرفي';

  @override
  String get welcomeHaveAccount => 'هل لديك حساب؟';

  @override
  String get welcomeSignIn => 'تسجيل الدخول';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get sectorCraftsmen => 'حرفيون';

  @override
  String get sectorDoctors => 'أطباء';

  @override
  String get sectorTransport => 'توصيل ونقل';

  @override
  String get categoryPlumbing => 'السباكة';

  @override
  String get categoryElectrical => 'الكهرباء';

  @override
  String get categoryCarpentry => 'النجارة';

  @override
  String get categoryPainting => 'الدهانات';

  @override
  String get categoryAirConditioning => 'التكييف';

  @override
  String get categoryGlass => 'الزجاج';

  @override
  String get categoryPlastering => 'المحارة';

  @override
  String get categoryAluminum => 'الألوميتال';

  @override
  String get categoryCeramics => 'السيراميك';

  @override
  String get categoryGypsumBoard => 'جبس بورد';

  @override
  String get categoryPorcelain => 'البورسلين';

  @override
  String get categoryApplianceMaintenance => 'صيانة الأجهزة';

  @override
  String get categoryPharmacy => 'صيدلية';

  @override
  String get categoryGeneralMedicine => 'طب عام';

  @override
  String get categoryDentistry => 'أسنان';

  @override
  String get categoryPediatrics => 'أطفال';

  @override
  String get categoryOrthopedics => 'عظام';

  @override
  String get categoryInternalMedicine => 'باطنة';

  @override
  String get categoryOphthalmology => 'عيون';

  @override
  String get categoryCardiology => 'قلب وأوعية';

  @override
  String get categoryEnt => 'أنف وأذن';

  @override
  String get categoryDermatology => 'جلدية';

  @override
  String get categoryGynecology => 'نساء وتوليد';

  @override
  String get categoryNeurology => 'مخ وأعصاب';

  @override
  String get categoryLabTests => 'تحاليل';

  @override
  String get categoryPhysicalTherapy => 'علاج طبيعي';

  @override
  String get categoryNutrition => 'تغذية';

  @override
  String get categoryRadiology => 'أشعة';

  @override
  String get categoryVaccinations => 'تطعيمات';

  @override
  String get categoryDelivery => 'دليفري';

  @override
  String get categoryErrands => 'مشاوير';

  @override
  String get commonAnd => 'و';
}
