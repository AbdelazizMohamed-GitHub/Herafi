import 'dart:async';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:herafi_app/core/app/failure/herafi_failure.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/core/services/auth_service.dart';
import 'package:herafi_app/core/services/user_service.dart';
import 'package:herafi_app/features/auth/domin/entity/user_entity.dart';
import 'package:herafi_app/features/auth/domin/repo/auth_repo.dart';

class AuthRepoImpl implements AuthRepo {
  AuthRepoImpl({required this.authService, required this.userService});

  final AuthService authService;
  final UserService userService;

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

      return Right(
        UserEntity(
          uid: firebaseUser.uid,
          name: firebaseUser.displayName ?? '',
          email: firebaseUser.email ?? '',
          photoUrl: firebaseUser.photoURL,
          createdAt: firebaseUser.metadata.creationTime,
        ),
      );
    } on GoogleSignInException catch (e) {
      debugPrint('GoogleSignInException: ${e.code}');
      if (e.code == GoogleSignInExceptionCode.canceled) {
        return const Left(GoogleSignInCancelledFailure());
      }
      return const Left(
        Failure(message: 'تعذر تسجيل الدخول باستخدام Google، حاول مرة أخرى'),
      );
    } catch (e) {
      return Left(_mapError(e, 'تعذر تسجيل الدخول'));
    }
  }

  @override
  Future<Either<Failure, void>> upsertGoogleUser({required UserEntity user}) =>
      _guard<void>(
        () => userService.upsertGoogleUser(user: user),
        'تعذر حفظ بيانات Google',
      );

  @override
  Future<Either<Failure, bool>> checkProfileCompleted() => _guard<bool>(
        userService.checkProfileCompleted,
        'تعذر التحقق من اكتمال الملف',
      );

  @override
  Future<Either<Failure, void>> signOut() =>
      _guard<void>(authService.signOut, 'تعذر تسجيل الخروج');

  @override
  Future<Either<Failure, void>> createAccount({
    required ServiceProviderModel herafi,
  }) =>
      _guard<void>(
        () => userService.createUserProfile(herafi: herafi),
        'تعذر حفظ الملف الشخصي',
      );

  Future<Either<Failure, T>> _guard<T>(
    Future<T> Function() action,
    String fallbackMessage,
  ) async {
    try {
      return Right(await action());
    } catch (e) {
      return Left(_mapError(e, fallbackMessage));
    }
  }

  Failure _mapError(Object e, String fallbackMessage) {
    debugPrint('AuthRepo error: $e');

    if (e is FirebaseException) return Failure.fromCode(e.code);
    if (e is TimeoutException || e is SocketException || e is HttpException) {
      return const Failure(message: 'لا يوجد اتصال بالإنترنت');
    }
    if (e is StateError) {
      return Failure(
        message: e.message == 'الملف الشخصي مكتمل بالفعل'
            ? 'تم إنشاء الحساب من قبل'
            : e.message,
      );
    }
    return Failure(message: '$fallbackMessage: $e');
  }
}