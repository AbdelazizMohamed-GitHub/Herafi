import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:herafi_app/core/app/failure/herafi_failure.dart';
import 'package:herafi_app/core/app/model/herafi_model.dart';

abstract class AuthRepo {
  Future<bool> hasInternetConnection();

  Future<Either<Failure, void>> sendOtp({required String phoneNumber});

  Future<Either<Failure, UserCredential>> verifyOtp({required String otp});

  Future<Either<Failure, void>> createAccount({required HerafiModel herafi});
  Future<bool> checkUserExists();
}
