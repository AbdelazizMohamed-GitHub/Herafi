import 'dart:async';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:herafi_app/core/app/failure/app_failure.dart';
import 'package:herafi_app/core/services/auth_service.dart';
import 'package:herafi_app/core/services/user_service.dart';
import 'package:herafi_app/features/settings/domin/setting_repo.dart';

class SettingRepoImpl extends SettingRepo {

   final UserService userService;
  final AuthService authService;

  SettingRepoImpl({required this.userService, required this.authService});
  Future<bool> _hasInternetConnection() async {
    try {
      final result = await InternetAddress.lookup(
        'example.com',
      ).timeout(const Duration(seconds: 5));
      return result.isNotEmpty && result.first.rawAddress.isNotEmpty;
    } on SocketException {
      return false;
    } on TimeoutException {
      return false;
    }
  }
   @override
  Future<Either<AppFailure, void>> deleteAccount() async {
    if (!await _hasInternetConnection()) {
      return const Left(AppFailure(message: 'اتأكد من الاتصال بالإنترنت'));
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


}