import 'package:dartz/dartz.dart';
import 'package:herafi_app/core/app/failure/herafi_failure.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/features/auth/domin/entity/user_entity.dart';

abstract class AuthRepo {
  Future<Either<Failure, UserEntity>> signInWithGoogle();

  Future<Either<Failure, UserEntity>> signUpWithEmailAndPassword({
    required String name,
    required String email,
    required String password,
  });

  Future<Either<Failure, UserEntity>> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<Either<Failure, void>> upsertGoogleUser({required UserEntity user});

  Future<Either<Failure, bool>> checkProfileCompleted();

  Future<Either<Failure, void>> signOut();

  Future<Either<Failure, void>> createAccount({
    required ServiceProviderModel herafi,
  });
  Future<Either<Failure, void>> ensureUserDocument({required UserEntity user});
}
