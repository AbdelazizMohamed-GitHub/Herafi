import 'package:dartz/dartz.dart';
import 'package:herafi_app/core/app/failure/herafi_failure.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/core/app/model/user_model.dart';

abstract class AuthRepo {
  // ---------- Sign up ----------
  Future<Either<Failure, void>> createUserAccountWithEmailAndPassword({
    required UserModel user,
    required String email,
    required String password,
  });

  Future<Either<Failure, void>> createServiceProviderAccountWithEmailAndPassword({
    required ServiceProviderModel provider,
    required String email,
    required String password,
  });

  Future<Either<Failure, void>> createUserAccountWithGoogle({UserModel? user});

  Future<Either<Failure, void>> createServiceProviderAccountWithGoogle({
    required ServiceProviderModel provider,
  });

  // ---------- Login ----------
  /// returns uid
  Future<Either<Failure, String>> loginWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<Either<Failure, ({String uid, bool isNewUser})>> loginWithGoogle();

  // ---------- Account ----------
  Future<Either<Failure, void>> deleteAccount();

  Future<Either<Failure, void>> signOut();
}