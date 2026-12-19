import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:herafi_app/core/app/failure/app_failure.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/core/app/model/user_model.dart';

abstract class AuthRepo {
  // ---------- Sign up ----------
  Future<Either<AppFailure, void>> createUserAccountWithEmailAndPassword({
    required UserModel user,
    required String email,
    required String password,
  });

  Future<Either<AppFailure, void>>
  createServiceProviderAccountWithEmailAndPassword({
    required ServiceProviderModel provider,
    required String email,
    required String password,
  });

  Future<Either<AppFailure, void>> createUserAccountWithGoogle({
    UserModel? user,
  });

  Future<Either<AppFailure, void>> createServiceProviderAccountWithGoogle({
    required ServiceProviderModel provider,
  });

  // ---------- Login ----------
  /// returns uid
  Future<Either<AppFailure, void>> loginWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<Either<AppFailure, void>> loginWithGoogle();

  // ---------- Account ----------
  Future<Either<AppFailure, void>> deleteAccount({
    AuthCredential? reauthCredential,
  });
  Future<Either<AppFailure, void>> signOut();
}
