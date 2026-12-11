import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:herafi_app/core/app/failure/herafi_failure.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/core/app/model/user_model.dart';
import 'package:herafi_app/core/services/auth_service.dart';
import 'package:herafi_app/features/auth/domin/repo/auth_repo.dart';

class AuthRepoImpl implements AuthRepo {
  AuthRepoImpl({required this.authService});

  final AuthService authService;

  // ---------- Sign up ----------
  @override
  Future<Either<Failure, void>> createUserAccountWithEmailAndPassword({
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
      return Left(Failure.fromCode(e.code));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>>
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
      return Left(Failure.fromCode(e.code));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> createUserAccountWithGoogle({
    UserModel? user,
  }) async {
    try {
      await authService.createUserAccountWithGoogle(user: user);
      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(Failure.fromCode(e.code));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> createServiceProviderAccountWithGoogle({
    required ServiceProviderModel provider,
  }) async {
    try {
      await authService.createServiceProviderAccountWithGoogle(
        provider: provider,
      );
      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(Failure.fromCode(e.code));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  // ---------- Login ----------
  @override
  Future<Either<Failure, String>> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final user = await authService.loginWithEmailAndPassword(
        email: email,
        password: password,
      );
      return Right(user.uid);
    } on FirebaseException catch (e) {
      return Left(Failure.fromCode(e.code));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, ({String uid, bool isNewUser})>>
      loginWithGoogle() async {
    try {
      final credential = await authService.loginWithGoogle();
      final user = credential.user;
      if (user == null) {
        return const Left(Failure(code: FailureCode.googleUserData));
      }
      return Right((
        uid: user.uid,
        isNewUser: credential.additionalUserInfo?.isNewUser ?? false,
      ));
    } on FirebaseException catch (e) {
      return Left(Failure.fromCode(e.code));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  // ---------- Account ----------
  @override
  Future<Either<Failure, void>> deleteAccount() async {
    try {
      await authService.deleteAccount();
      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(Failure.fromCode(e.code));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> signOut() async {
    try {
      await authService.signOut();
      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(Failure.fromCode(e.code));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }
}