import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:herafi_app/core/app/failure/app_failure.dart';
import 'package:herafi_app/features/auth/domin/repo/auth_repo.dart';
import 'package:herafi_app/features/profile/domin/repo/profile_repo.dart';
import 'package:herafi_app/features/settings/domin/setting_repo.dart';
import 'package:herafi_app/features/settings/presention/cubit/account_setting_state.dart';

class AccountSettingCubit extends Cubit<AccountSettingState> {
  AccountSettingCubit({required this.settingRepo, required this.authRepo})
    : super(AccountSettingInitail());
  final SettingRepo settingRepo ;
  final AuthRepo authRepo;
  Future<void> userLogout() async {
    final result = await authRepo.signOut();

    result.fold(
      (failure) => emit(AccountSettingFailure(failure: failure)),
      (_) => emit(ProfileLoggedOut()),
    );
  }

  /// حذف الحساب
  Future<void> deleteAccount() async {
    emit(DeletedAccountLoading());

    final result = await settingRepo.deleteAccount();

    result.fold((failure) {
      if (failure.message == 'يلزم تأكيد الهوية أولًا') {
        final isGoogle =
            FirebaseAuth.instance.currentUser?.providerData.any(
              (p) => p.providerId == 'google.com',
            ) ??
            false;
        emit(AccountDeleteRequiresReauth(isGoogle: isGoogle));
      } else {
        emit(AccountSettingFailure(failure: failure));
      }
    }, (_) => emit(AccountDeleted()));
  }

  Future<void> reauthWithPasswordAndDelete(String password) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null || user.email == null) return;

    emit(DeletedAccountLoading());
    try {
      final credential = EmailAuthProvider.credential(
        email: user.email!,
        password: password,
      );
      await user.reauthenticateWithCredential(credential);
    } on FirebaseAuthException catch (e) {
      final msg = (e.code == 'wrong-password' || e.code == 'invalid-credential')
          ? 'كلمة المرور غير صحيحة'
          : (e.message ?? 'تعذر التحقق');
      emit(AccountSettingFailure(failure: AppFailure(message: msg)));
      return;
    }
    await deleteAccount();
  }

  Future<void> reauthWithGoogleAndDelete() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    emit(DeletedAccountLoading());
    try {
      // لو بتعمل initialize في main أو في كود تسجيل الدخول، شيل السطر ده
      await GoogleSignIn.instance.initialize();

      final googleUser = await GoogleSignIn.instance.authenticate();
      final idToken = googleUser.authentication.idToken;

      final credential = GoogleAuthProvider.credential(idToken: idToken);
      await user.reauthenticateWithCredential(credential);
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        emit(AccountSettingInitail()); // المستخدم لغى
      } else {
        emit(
          AccountSettingFailure(
            failure: AppFailure(message: 'تعذر تسجيل الدخول بجوجل'),
          ),
        );
      }
      return;
    } on FirebaseAuthException catch (e) {
      emit(
        AccountSettingFailure(
          failure: AppFailure(message: e.message ?? 'تعذر التحقق'),
        ),
      );
      return;
    }
    await deleteAccount();
  }
}
