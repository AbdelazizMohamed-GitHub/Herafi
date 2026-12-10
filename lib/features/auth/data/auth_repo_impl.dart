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
        return const Left(Failure(code: FailureCode.googleUserData));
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
      return const Left(Failure(code: FailureCode.googleSignIn));
    } catch (e) {
      return Left(_mapError(e, FailureCode.googleSignIn));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signUpWithEmailAndPassword({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final credential = await authService.signUpWithEmailAndPassword(
        name: name,
        email: email,
        password: password,
      );
      final firebaseUser = credential.user;
      if (firebaseUser == null) {
        return const Left(Failure(code: FailureCode.userNotFound));
      }

      final user = UserEntity(
        uid: firebaseUser.uid,
        name: name.trim(),
        email: firebaseUser.email ?? email.trim(),
        photoUrl: firebaseUser.photoURL,
        createdAt: firebaseUser.metadata.creationTime,
      );
      await userService.upsertUser(user: user);
      return Right(user);
    } catch (e) {
      return Left(_mapError(e, FailureCode.saveUserData));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await authService.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      final firebaseUser = credential.user;
      if (firebaseUser == null) {
        return const Left(Failure(code: FailureCode.userNotFound));
      }

      return Right(
        UserEntity(
          uid: firebaseUser.uid,
          name: firebaseUser.displayName ?? '',
          email: firebaseUser.email ?? email.trim(),
          photoUrl: firebaseUser.photoURL,
          createdAt: firebaseUser.metadata.creationTime,
        ),
      );
    } catch (e) {
      return Left(_mapError(e, FailureCode.userNotFound));
    }
  }

  @override
  Future<Either<Failure, void>> upsertGoogleUser({required UserEntity user}) =>
      _guard<void>(
        () => userService.upsertGoogleUser(user: user),
        FailureCode.saveGoogleData,
      );

  @override
  Future<Either<Failure, bool>> checkProfileCompleted() =>
      _guard<bool>(userService.checkProfileCompleted, FailureCode.checkProfile);

  @override
  Future<Either<Failure, void>> signOut() =>
      _guard<void>(authService.signOut, FailureCode.signOut);

  @override
  Future<Either<Failure, void>> createAccount({
    required ServiceProviderModel herafi,
  }) => _guard<void>(
    () => userService.createUserProfile(herafi: herafi),
    FailureCode.saveProfile,
  );

  Future<Either<Failure, T>> _guard<T>(
    Future<T> Function() action,
    FailureCode fallbackCode,
  ) async {
    try {
      return Right(await action());
    } catch (e) {
      return Left(_mapError(e, fallbackCode));
    }
  }

  Failure _mapError(Object e, FailureCode fallbackCode) {
    debugPrint('AuthRepo error: $e');

    if (e is FirebaseException) return Failure.fromCode(e.code);
    if (e is TimeoutException || e is SocketException || e is HttpException) {
      return const Failure(code: FailureCode.network);
    }
    if (e is StateError) {
      final failure = Failure.fromCode(e.message);
      if (failure.code != FailureCode.unknown) return failure;
    }
    return Failure(code: fallbackCode);
  }

  @override
  Future<Either<Failure, void>> ensureUserDocument({required UserEntity user}) async {
    return _guard<void>(
      () => userService.ensureUserDocument(user: user),
      FailureCode.saveUserData,
    );
  }
}
