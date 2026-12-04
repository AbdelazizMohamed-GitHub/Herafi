import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:herafi_app/core/app/failure/herafi_failure.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';

abstract class AuthRepo {
  Future<bool> hasInternetConnection();

  Future<Either<Failure, void>> sendOtp({required String phoneNumber});

  Future<Either<Failure, UserCredential>> verifyOtp({required String otp});

  Future<Either<Failure, void>> createAccount({
    required ServiceProviderModel herafi,
  });
  Future<bool> checkUserExists();
}
