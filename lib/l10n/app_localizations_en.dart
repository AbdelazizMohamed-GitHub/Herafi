// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Herafi';

  @override
  String get brandName => 'Herafi';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonSettings => 'Settings';

  @override
  String get commonRetry => 'Try again';

  @override
  String get commonConfirm => 'Confirm';

  @override
  String get commonSave => 'Save';

  @override
  String get commonLoading => 'Loading...';

  @override
  String get commonAll => 'All';

  @override
  String get commonNoAddress => 'No address available';

  @override
  String get commonNoData => 'No data available';

  @override
  String get commonNoResults => 'No matching results found';

  @override
  String commonNoProvidersInCategory(String sector) {
    return 'No $sector in this category';
  }

  @override
  String get commonLocationOnMap => 'Location on map';

  @override
  String get commonLocationSetOnMap => 'Location selected on the map';

  @override
  String get commonNameRequired => 'Please enter your name';

  @override
  String get commonPhoneRequired => 'Please enter a phone number';

  @override
  String get commonLocationRequired => 'Please enter a location';

  @override
  String get commonJobRequired => 'Please choose a trade';

  @override
  String commonEnterField(String field) {
    return 'Please enter $field';
  }

  @override
  String commonSearchFieldHint(String category) {
    return 'Search for $category';
  }

  @override
  String get commonSearchQueryRequired => 'Please enter a search term';

  @override
  String get commonNoInternet => 'No internet connection';

  @override
  String get failureInvalidEmail => 'The email address is invalid';

  @override
  String get failureUserDisabled => 'This account has been disabled';

  @override
  String get failureUserNotFound => 'No account was found';

  @override
  String get failureWrongPassword => 'The password is incorrect';

  @override
  String get failureEmailAlreadyInUse =>
      'This email is already registered. If you used Google, sign in with Google';

  @override
  String get failureSaveUserData => 'Could not save your account details';

  @override
  String get failureSignInMethodDisabled =>
      'This sign-in method is not enabled';

  @override
  String get failureWeakPassword => 'The password is too weak';

  @override
  String get failureAccountMismatch => 'The account details do not match';

  @override
  String get failureAccountVerification =>
      'Could not verify the account details';

  @override
  String get failureRecentLoginRequired =>
      'For security, sign in again before deleting your account';

  @override
  String get failurePermissionDenied =>
      'You do not have permission to perform this action';

  @override
  String get failureDataNotFound => 'The requested data could not be found';

  @override
  String get failureAlreadyExists => 'This item already exists';

  @override
  String get failureTimeout => 'The request took too long. Please try again';

  @override
  String get failureRateLimit =>
      'The limit was exceeded. Please try again later';

  @override
  String get failureServiceUnavailable =>
      'The service is temporarily unavailable';

  @override
  String get failureDataLoss => 'Some data was lost';

  @override
  String get failureNotAuthenticated => 'You are not signed in';

  @override
  String get failureGeneric =>
      'Something went wrong while processing the request';

  @override
  String get failureGoogleCancelled => 'Google sign-in was cancelled';

  @override
  String failureErrorDetails(String message) {
    return 'An error occurred: $message';
  }

  @override
  String get failureGoogleUserData =>
      'Could not retrieve your Google account details';

  @override
  String get failureGoogleSignIn =>
      'Could not sign in with Google. Please try again';

  @override
  String get failureSaveGoogleData =>
      'Could not save your Google account details';

  @override
  String get failureCheckProfile =>
      'Could not check whether your profile is complete';

  @override
  String get failureSignOut => 'Could not sign out';

  @override
  String get failureSessionExpired =>
      'Your session expired. Please sign in again';

  @override
  String get failureSaveProfile => 'Could not save your profile';

  @override
  String get failureDeleteAccount => 'Could not delete the account';

  @override
  String get failureAccountAlreadyCreated =>
      'This account has already been created';

  @override
  String get failureReviewIdentifiers => 'Could not verify the review details';

  @override
  String get failureSignInToReview => 'Sign in to leave a review';

  @override
  String get failureReviewOwnProfile => 'You cannot review your own profile';

  @override
  String get failureLocationServiceDisabled =>
      'Turn on location services and try again';

  @override
  String get failureLocationPermission =>
      'Allow location access to use your current location';

  @override
  String get failureLocationPermissionPermanentlyDenied =>
      'Location permission is denied. Enable it in app settings';

  @override
  String get failureLocationTimeout =>
      'Finding your location took too long. Please try again';

  @override
  String get failureLocationUnavailable =>
      'Could not determine your current location';

  @override
  String get validatorNameTooShort => 'Your name must be at least 3 characters';

  @override
  String get validatorEmailRequired => 'Please enter your email address';

  @override
  String get validatorEmailInvalid => 'Enter a valid email address';

  @override
  String get validatorPasswordRequired => 'Please enter your password';

  @override
  String get validatorPasswordTooShort =>
      'Password must be at least 8 characters';

  @override
  String get validatorPasswordsDoNotMatch => 'Passwords do not match';

  @override
  String get validatorPhoneInvalid => 'Enter a valid Egyptian phone number';

  @override
  String get validatorLocationTooShort =>
      'The location must be at least 3 characters';

  @override
  String get signInTitle => 'Sign in';

  @override
  String get signInWithGoogle => 'Sign in with Google';

  @override
  String get signInGoogleContinue => 'Continue with Google';

  @override
  String get signInLoading => 'Signing in...';

  @override
  String get signInEmailLabel => 'Email';

  @override
  String get signInEmailHint => 'Enter your email';

  @override
  String get signInPasswordLabel => 'Password';

  @override
  String get signInPasswordHint => 'Enter your password';

  @override
  String get signInEmailSubmit => 'Sign in';

  @override
  String get signInEmailSubmitting => 'Signing in...';

  @override
  String get signInCreateAccountWithEmail =>
      'Create account with email and password';

  @override
  String get signUpTitle => 'Create an account';

  @override
  String get emailSignUpEmailLabel => 'Email';

  @override
  String get emailSignUpEmailHint => 'Enter your email';

  @override
  String get emailSignUpPasswordLabel => 'Password';

  @override
  String get emailSignUpPasswordHint => 'Create a password';

  @override
  String get emailSignUpConfirmPasswordLabel => 'Confirm password';

  @override
  String get emailSignUpConfirmPasswordHint => 'Re-enter your password';

  @override
  String get emailSignUpSubmit => 'Sign up';

  @override
  String get emailSignUpSubmitting => 'Creating account...';

  @override
  String get emailSignUpShowPassword => 'Show password';

  @override
  String get emailSignUpHidePassword => 'Hide password';

  @override
  String get emailSignUpAlreadyHaveAccount => 'Already have an account?';

  @override
  String get emailSignUpSignIn => 'Log in';

  @override
  String get commonOr => 'or';

  @override
  String get signUpNameLabel => 'Name';

  @override
  String get signUpNameHint => 'Enter your name';

  @override
  String get signUpCategoryLabel => 'Account type';

  @override
  String get signUpCustomer => 'Customer';

  @override
  String get signUpProvider => 'Service provider';

  @override
  String get signUpSpecialtyLabel => 'Specialty';

  @override
  String get signUpSpecialtyHint => 'Choose your specialty';

  @override
  String get signUpPhoneRequiredLabel =>
      'Phone number (required for service providers)';

  @override
  String get signUpPhoneOptionalLabel => 'Phone number (optional)';

  @override
  String get signUpPhoneHint => 'Phone number';

  @override
  String get signUpChooseSpecialtyFirst => 'Choose a specialty first';

  @override
  String get signUpCreateAccount => 'Create account';

  @override
  String get signUpCreatingAccount => 'Creating account...';

  @override
  String get signUpAlreadyHaveAccount => 'Already have an account?';

  @override
  String get signUpGoToSignIn => 'Sign in';

  @override
  String get signUpSessionExpired =>
      'Your session expired. Please sign in again';

  @override
  String get signUpExitTitle => 'Your account isn\'t complete';

  @override
  String get signUpExitMessage =>
      'Your details are not finished yet. Do you want to continue signing up?';

  @override
  String get signUpExitContinue => 'Continue';

  @override
  String get signUpExitCancel => 'Cancel and sign out';

  @override
  String get signUpCheckAuthFailed => 'Could not verify your sign-in status';

  @override
  String get signUpGenericError =>
      'Something went wrong. Check your internet connection';

  @override
  String get homeTitle => 'Home';

  @override
  String get homeCategoriesTitle => 'Categories';

  @override
  String get homeProviderLocationOnMap => 'Location on map';

  @override
  String get searchResultsTitle => 'Search results';

  @override
  String get searchClearHistoryFailed => 'Could not clear search history';

  @override
  String get searchSortNewest => 'Newest';

  @override
  String get searchSortHighestRated => 'Highest rated';

  @override
  String get searchSortNearest => 'Nearest';

  @override
  String get searchLocationLoading => 'Finding your location...';

  @override
  String get searchHistoryTitle => 'Recently viewed craftsmen';

  @override
  String get searchHistoryClear => 'Clear';

  @override
  String get searchHistoryLoadFailed => 'Could not load search history';

  @override
  String get searchStart => 'Start searching';

  @override
  String get searchClearHistory => 'Clear search history';

  @override
  String get searchNoMatchingResults => 'No matching results found';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileEditTitle => 'Edit profile';

  @override
  String get profileSettingsTooltip => 'Settings';

  @override
  String get profileDeleteDialogTitle => 'Delete account';

  @override
  String get profileDeleteDialogMessage =>
      'Your account and all its data will be permanently deleted and cannot be recovered. Are you sure?';

  @override
  String get profileDeleteConfirmationMessage =>
      'Your account and all its data will be permanently deleted and cannot be recovered. Are you sure?';

  @override
  String get profileEditButton => 'Edit profile';

  @override
  String get profilePhoneLabel => 'Phone number';

  @override
  String get profileLocationLabel => 'Location';

  @override
  String get profileLocationNotSet => 'Location selected on the map';

  @override
  String get profileMapOpenFailed => 'Could not open the map';

  @override
  String get profileCallButton => 'Call';

  @override
  String get profileWhatsAppButton => 'WhatsApp';

  @override
  String get profileRetryButton => 'Try again';

  @override
  String get profileReviewedButton => 'Reviewed';

  @override
  String get profileAddReviewButton => 'Add a review';

  @override
  String get profileAddReviewTitle => 'Rate your experience';

  @override
  String get profileChooseRating => 'Choose a star rating';

  @override
  String get profileChooseRatingFirst => 'Choose a star rating first';

  @override
  String get profileSubmitReview => 'Submit review';

  @override
  String profileReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# reviews',
      one: '# review',
      zero: 'No reviews',
    );
    return '$_temp0';
  }

  @override
  String get profileSelectLocationTitle => 'Set the provider\'s location';

  @override
  String get profileCurrentLocationTooltip => 'My location';

  @override
  String get profileCurrentLocationButton => 'My location';

  @override
  String get profileMapAttribution => '© OpenStreetMap contributors';

  @override
  String get profileSelectWorkshopLocationHint =>
      'Tap the map to set the workshop location or service area';

  @override
  String get profileChangeSelectedLocationHint =>
      'Location selected. Move the map and tap to change it';

  @override
  String get profileConfirmLocation => 'Confirm location';

  @override
  String get profileEditName => 'Edit name';

  @override
  String get profileEditLocation => 'Edit location';

  @override
  String get profileChooseLocationOnMap => 'Choose location on map';

  @override
  String get profileSavingChanges => 'Saving changes...';

  @override
  String get profileSave => 'Save changes';

  @override
  String get profileSaving => 'Saving...';

  @override
  String get profileChooseFirstJob => 'Choose your first trade';

  @override
  String get profileJobsMustDiffer => 'The two trades must be different';

  @override
  String get profileDeleteSecondJob => 'Remove second trade';

  @override
  String get profileImageNotSelected => 'No image was selected';

  @override
  String get profileImageCropTitle => 'Crop image';

  @override
  String get profileTapToCall => 'Call';

  @override
  String get profileTapToWhatsApp => 'WhatsApp';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsLanguageLabel => 'Language';

  @override
  String get settingsThemeLabel => 'Theme';

  @override
  String get settingsThemeDarkCurrent => 'Dark (tap to change)';

  @override
  String get settingsThemeLightCurrent => 'Light (tap to change)';

  @override
  String get settingsPrivacyLabel => 'Privacy';

  @override
  String get settingsPrivacyDescription =>
      'Privacy policy and account settings';

  @override
  String get settingsAppPreferences => 'App preferences';

  @override
  String get settingsAccountManagement => 'Account management';

  @override
  String get settingsLogout => 'Sign out';

  @override
  String get settingsDeleteAccount => 'Delete account';

  @override
  String get settingsDeleteFailed =>
      'Could not delete the account. Please try again';

  @override
  String get settingsLanguageArabicName => 'العربية';

  @override
  String get settingsLanguageEnglishName => 'English';

  @override
  String get welcomeGreeting => 'Welcome to';

  @override
  String get welcomeChooseAccountType => 'Choose an account type to continue';

  @override
  String get welcomeCustomer => 'I\'m a customer';

  @override
  String get welcomeProvider => 'I\'m a craftsman';

  @override
  String get welcomeServiceDescription =>
      'Find trusted local professionals for home services';

  @override
  String get welcomeChooseCustomer => 'Continue as a customer';

  @override
  String get welcomeChooseProvider => 'Continue as a service provider';

  @override
  String get welcomeHaveAccount => 'Already have an account?';

  @override
  String get welcomeSignIn => 'Sign in';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get sectorCraftsmen => 'Craftsmen';

  @override
  String get sectorDoctors => 'Doctors';

  @override
  String get sectorTransport => 'Delivery & transport';

  @override
  String get categoryPlumbing => 'Plumbing';

  @override
  String get categoryElectrical => 'Electrical work';

  @override
  String get categoryCarpentry => 'Carpentry';

  @override
  String get categoryPainting => 'Painting';

  @override
  String get categoryAirConditioning => 'Air conditioning';

  @override
  String get categoryGlass => 'Glasswork';

  @override
  String get categoryPlastering => 'Plastering';

  @override
  String get categoryAluminum => 'Aluminum work';

  @override
  String get categoryCeramics => 'Tiling';

  @override
  String get categoryGypsumBoard => 'Drywall';

  @override
  String get categoryPorcelain => 'Porcelain tiling';

  @override
  String get categoryApplianceMaintenance => 'Appliance repair';

  @override
  String get categoryPharmacy => 'Pharmacy';

  @override
  String get categoryGeneralMedicine => 'General medicine';

  @override
  String get categoryDentistry => 'Dentistry';

  @override
  String get categoryPediatrics => 'Pediatrics';

  @override
  String get categoryOrthopedics => 'Orthopedics';

  @override
  String get categoryInternalMedicine => 'Internal medicine';

  @override
  String get categoryOphthalmology => 'Eye care';

  @override
  String get categoryCardiology => 'Cardiology';

  @override
  String get categoryEnt => 'Ear, nose & throat';

  @override
  String get categoryDermatology => 'Dermatology';

  @override
  String get categoryGynecology => 'Obstetrics & gynecology';

  @override
  String get categoryNeurology => 'Neurology';

  @override
  String get categoryLabTests => 'Lab tests';

  @override
  String get categoryPhysicalTherapy => 'Physical therapy';

  @override
  String get categoryNutrition => 'Nutrition';

  @override
  String get categoryRadiology => 'Radiology';

  @override
  String get categoryVaccinations => 'Vaccinations';

  @override
  String get categoryDelivery => 'Delivery';

  @override
  String get categoryErrands => 'Errands';

  @override
  String get commonAnd => 'and';
}
