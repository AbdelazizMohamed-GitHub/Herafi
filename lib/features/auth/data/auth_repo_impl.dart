import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:herafi_app/core/app/failure/app_failure.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/core/app/model/user_model.dart';
import 'package:herafi_app/core/services/auth_service.dart';
import 'package:herafi_app/features/auth/domin/repo/auth_repo.dart';

class AuthRepoImpl implements AuthRepo {
  AuthRepoImpl({required this.authService});

  final AuthService authService;

  // ---------- Sign up ----------
  @override
  Future<Either<AppFailure, void>> createUserAccountWithEmailAndPassword({
    required UserModel user,
    required String email,
    required String password,
  }) async {
    try {
      await authService.createUserAccountWithEmailAndPassword(
        user: user,
        email: email,
        password: password,
      );
      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(AppFailure.fromCode(e.code));
    } catch (e) {
      return Left(AppFailure(message: _unexpected(e)));
    }
  }

  @override
  Future<Either<AppFailure, void>>
  createServiceProviderAccountWithEmailAndPassword({
    required ServiceProviderModel provider,
    required String email,
    required String password,
  }) async {
    try {
      await authService.createServiceProviderAccountWithEmailAndPassword(
        provider: provider,
        email: email,
        password: password,
      );
      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(AppFailure.fromCode(e.code));
    } catch (e) {
      return Left(AppFailure(message: _unexpected(e)));
    }
  }

  @override
  Future<Either<AppFailure, void>> createUserAccountWithGoogle({
    UserModel? user,
  }) async {
    try {
      await authService.createUserAccountWithGoogle(user: user);
      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(AppFailure.fromCode(e.code));
    } catch (e) {
      return Left(AppFailure(message: _unexpected(e)));
    }
  }

  @override
  Future<Either<AppFailure, void>> createServiceProviderAccountWithGoogle({
    required ServiceProviderModel provider,
  }) async {
    try {
      await authService.createServiceProviderAccountWithGoogle(
        provider: provider,
      );
      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(AppFailure.fromCode(e.code));
    } catch (e) {
      return Left(AppFailure(message: _unexpected(e)));
    }
  }

  // ---------- Login ----------
  @override
  Future<Either<AppFailure, String>> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final user = await authService.loginWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (!await authService.userDocExists(user.uid)) {
        await authService.signOut();
        return const Left(AppFailure(message: 'بيانات الحساب غير موجودة'));
      }

      return Right(user.uid);
    } on FirebaseException catch (e) {
      return Left(AppFailure.fromCode(e.code));
    } catch (e) {
      return Left(AppFailure(message: _unexpected(e)));
    }
  }

  @override
  Future<Either<AppFailure, void>> loginWithGoogle() async {
    try {
      final credential = await authService.loginWithGoogle();
      final user = credential.user;
      if (user == null) {
        return const Left(AppFailure(message: 'معرفناش نجيب بيانات حساب جوجل'));
      }

      if (!await authService.userDocExists(user.uid)) {
        await authService.signOut();
        return const Left(AppFailure(message: 'بيانات الحساب غير موجودة'));
      }

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(AppFailure.fromCode(e.code));
    } catch (e) {
      return Left(AppFailure(message: _unexpected(e)));
    }
  }

  // ---------- Account ----------
  @override
  Future<Either<AppFailure, void>> deleteAccount({
    AuthCredential? reauthCredential,
  }) async {
    try {
      await authService.deleteAccount(reauthCredential: reauthCredential);
      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(AppFailure.fromCode(e.code));
    } catch (e) {
      return Left(AppFailure(message: _unexpected(e)));
    }
  }

  @override
  Future<Either<AppFailure, void>> signOut() async {
    try {
      await authService.signOut();
      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(AppFailure.fromCode(e.code));
    } catch (e) {
      return Left(AppFailure(message: _unexpected(e)));
    }
  }

  /// رسالة عامة للمستخدم، والخطأ الأصلي يتسجّل في الـ log
  String _unexpected(Object e) {
    debugPrint('AuthRepo unexpected error: $e');
    return 'حصل خطأ غير متوقع';
  }
}
