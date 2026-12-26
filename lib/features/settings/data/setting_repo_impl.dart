import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:elbalad_app/core/app/failure/app_failure.dart';
import 'package:elbalad_app/core/app/utils/app_functions.dart';
import 'package:elbalad_app/core/services/auth_service.dart';
import 'package:elbalad_app/core/services/user_service.dart';
import 'package:elbalad_app/features/settings/domin/setting_repo.dart';

class SettingRepoImpl extends SettingRepo {
  final UserService userService;
  final AuthService authService;

  SettingRepoImpl({required this.userService, required this.authService});

  @override
  Future<Either<AppFailure, void>> deleteAccount() async {
    if (!await AppFunctions.hasInternetConnection()) {
      return const Left(
        AppFailure(message: 'اتأكد من الاتصال بالإنترنت', isNoInternet: true),
      );
    }
    try {
      await userService.deleteUserData();
      return const Right(null);
    } on StateError catch (e) {
      if (e.message == 'requires_recent_login') {
        return Left(AppFailure(message: 'يلزم تأكيد الهوية أولًا'));
      }
      return Left(AppFailure(message: e.message));
    } on FirebaseAuthException catch (e) {
      return Left(AppFailure(message: e.message ?? 'حدث خطأ'));
    } catch (e) {
      return Left(AppFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<AppFailure, void>> signOut() async {
    try {
      if (!await AppFunctions.hasInternetConnection()) {
        return const Left(
          AppFailure(message: 'اتأكد من الاتصال بالإنترنت', isNoInternet: true),
        );
      }
      await authService.signOut();
      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(AppFailure.fromCode(e.code));
    } catch (e) {
      return Left(AppFailure(message: e.toString()));
    }
  }

  /// رسالة عامة للمستخدم، والخطأ الأصلي يتسجّل في الـ log
}
