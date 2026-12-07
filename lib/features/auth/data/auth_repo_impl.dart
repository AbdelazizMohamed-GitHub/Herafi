import 'dart:async';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:herafi_app/core/app/failure/herafi_failure.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/core/services/auth_service.dart';
import 'package:herafi_app/core/services/user_service.dart';
import 'package:herafi_app/features/auth/domin/repo/auth_repo.dart';
import 'package:herafi_app/features/auth/domin/entity/user_entity.dart';

class AuthRepoImpl implements AuthRepo {
  final AuthService authService;
  final UserService userService;

  AuthRepoImpl({required this.authService, required this.userService});

  @override
  Future<Either<Failure, UserEntity>> signInWithGoogle() async {
    try {
      final credential = await authService.signInWithGoogle();
      final firebaseUser = credential.user;
      if (firebaseUser == null) {
        return const Left(
          Failure(message: 'تعذر الحصول على بيانات حساب Google'),
        );
      }

      final user = UserEntity(
        uid: firebaseUser.uid,
        name: firebaseUser.displayName ?? '',
        email: firebaseUser.email ?? '',
        photoUrl: firebaseUser.photoURL,
        createdAt: firebaseUser.metadata.creationTime,
      );
      return Right(user);
    } on GoogleSignInException catch (e) {
      debugPrint('FirebaseAuthException: ${e.code} }');

      if (e.code == GoogleSignInExceptionCode.canceled) {
        return const Left(GoogleSignInCancelledFailure());
      }
      return const Left(
        Failure(message: 'تعذر تسجيل الدخول باستخدام Google، حاول مرة أخرى'),
      );
    } on FirebaseAuthException catch (e) {
      debugPrint('FirebaseAuthException: ${e.code} | ${e.message}');

      return Left(Failure.fromCode(e.code));
    } on FirebaseException catch (e) {
      return Left(Failure.fromCode(e.code));
    } on TimeoutException {
      return const Left(Failure(message: 'لا يوجد اتصال بالإنترنت'));
    } on SocketException {
      return const Left(Failure(message: 'لا يوجد اتصال بالإنترنت'));
    } on HttpException {
      return const Left(Failure(message: 'لا يوجد اتصال بالإنترنت'));
    } on Exception catch (e) {
      debugPrint('Google sign-in error: $e');

      return Left(Failure(message: 'تعذر تسجيل الدخول: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> upsertGoogleUser({
    required UserEntity user,
  }) async {
    try {
      await userService.upsertGoogleUser(user: user);
      return const Right(null);
    } on FirebaseException catch (error) {
      return Left(Failure.fromCode(error.code));
    } on TimeoutException {
      return const Left(Failure(message: 'لا يوجد اتصال بالإنترنت'));
    } on SocketException {
      return const Left(Failure(message: 'لا يوجد اتصال بالإنترنت'));
    } on StateError catch (error) {
      return Left(Failure(message: error.message));
    } on Exception catch (error) {
      return Left(Failure(message: 'تعذر حفظ بيانات Google: $error'));
    }
  }

  @override
  Future<Either<Failure, bool>> checkProfileCompleted() async {
    try {
      return Right(await userService.checkProfileCompleted());
    } on FirebaseException catch (error) {
      return Left(Failure.fromCode(error.code));
    } on TimeoutException {
      return const Left(Failure(message: 'لا يوجد اتصال بالإنترنت'));
    } on SocketException {
      return const Left(Failure(message: 'لا يوجد اتصال بالإنترنت'));
    } on StateError catch (error) {
      return Left(Failure(message: error.message));
    } on Exception catch (error) {
      return Left(Failure(message: 'تعذر التحقق من اكتمال الملف: $error'));
    }
  }

  @override
  Future<Either<Failure, void>> signOut() async {
    try {
      await authService.signOut();
      return const Right(null);
    } on FirebaseAuthException catch (e) {
      return Left(Failure.fromCode(e.code));
    } on Exception catch (e) {
      return Left(Failure(message: 'تعذر تسجيل الخروج: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> createAccount({
    required ServiceProviderModel herafi,
  }) async {
    try {
      await userService.createUserProfile(herafi: herafi);
      return const Right(null);
    } on FirebaseAuthException catch (e) {
      return Left(Failure.fromCode(e.code));
    } on FirebaseException catch (e) {
      return Left(Failure.fromCode(e.code));
    } on StateError catch (e) {
      final message = e.message == 'الملف الشخصي مكتمل بالفعل'
          ? 'تم إنشاء الحساب من قبل'
          : e.message;
      return Left(Failure(message: message));
    } on Exception catch (e) {
      return Left(Failure(message: 'تعذر حفظ الملف الشخصي: $e'));
    }
  }
}
