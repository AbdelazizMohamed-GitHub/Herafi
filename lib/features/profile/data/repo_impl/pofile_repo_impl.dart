import 'dart:typed_data';
import 'dart:async';
import 'dart:developer' as developer;
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:herafi_app/core/app/failure/herafi_failure.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart'
    show ServiceProviderModel;
import 'package:herafi_app/core/services/auth_service.dart';
import 'package:herafi_app/core/services/user_service.dart';
import 'package:herafi_app/features/profile/domin/model/review_model.dart';
import 'package:herafi_app/features/profile/domin/repo/profile_repo.dart';

class ProfileRepoImpl implements ProfileRepo {
  final UserService userService;
  final AuthService authService;
  ProfileRepoImpl({required this.userService, required this.authService});

  Future<bool> _hasInternetConnection() async {
    try {
      final result = await InternetAddress.lookup(
        'example.com',
      ).timeout(const Duration(seconds: 5));
      return result.isNotEmpty && result.first.rawAddress.isNotEmpty;
    } on SocketException {
      return false;
    } on TimeoutException {
      return false;
    }
  }

  @override
  Future<Either<Failure, ServiceProviderModel>> getHerafiData() async {
    try {
      final herafiModel = await userService.getHerafiData();
      if (herafiModel != null) {
        return Right(herafiModel);
      } else {
        return const Left(Failure(code: FailureCode.userNotFound));
      }
    } on FirebaseAuthException catch (e) {
      return Left(Failure.fromCode(e.code));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, ServiceProviderModel>> getHerafiById({
    required String herafiId,
  }) async {
    try {
      final herafi = await userService.getHerafiById(herafiId: herafiId);
      if (herafi != null) {
        return Right(herafi);
      }
      return const Left(Failure(code: FailureCode.userNotFound));
    } on FirebaseAuthException catch (e) {
      return Left(Failure.fromCode(e.code));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ReviewModel>>> getReviews({
    required String herafiId,
  }) async {
    try {
      final reviews = await userService.getReviews(herafiId: herafiId);
      return Right(reviews);
    } on FirebaseException catch (e) {
      return Left(Failure.fromCode(e.code));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> hasUserReviewed({
    required String herafiId,
  }) async {
    try {
      final hasReviewed = await userService.hasUserReviewed(herafiId: herafiId);
      return Right(hasReviewed);
    } on FirebaseException catch (e) {
      return Left(Failure.fromCode(e.code));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> addReview({
    required String herafiId,
    required String userId,
    required String userName,
    required int rating,
    required String comment,
  }) async {
    if (herafiId.isEmpty || userId.isEmpty) {
      return const Left(Failure(code: FailureCode.reviewIdentifiers));
    }

    try {
      await userService.addReview(
        herafiId: herafiId,
        userId: userId,
        userName: userName,
        rating: rating,
        comment: comment,
      );
      return const Right(true);
    } on FirebaseException catch (e) {
      return Left(Failure.fromCode(e.code));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateProfileData({
    required Uint8List? selectedImage,
    required ServiceProviderModel herafi,
  }) async {
    if (!await _hasInternetConnection()) {
      return const Left(Failure(code: FailureCode.network));
    }

    try {
      await userService.updateProfileData(
        herafi: herafi,
        selectedImage: selectedImage,
      );

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(Failure.fromCode(e.code));
    } on SocketException {
      return const Left(Failure(code: FailureCode.network));
    } on TimeoutException {
      return const Left(Failure(code: FailureCode.network));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteAccount() async {
    if (!await _hasInternetConnection()) {
      return const Left(Failure(code: FailureCode.network));
    }
    try {
      await userService.deleteUserData();
      await authService.deleteAccount();
      return const Right(null);
    } on FirebaseAuthException catch (e, stackTrace) {
      developer.log(
        'Account deletion authentication failure (${e.code})',
        error: e,
        stackTrace: stackTrace,
      );
      return Left(Failure.fromCode(e.code));
    } on FirebaseException catch (e, stackTrace) {
      developer.log(
        'Account deletion Firebase failure (${e.code})',
        error: e,
        stackTrace: stackTrace,
      );
      return Left(Failure.fromCode(e.code));
    } on StateError catch (e) {
      return Left(Failure(message: e.message));
    } catch (error, stackTrace) {
      developer.log(
        'Account deletion failed',
        error: error,
        stackTrace: stackTrace,
      );
      return Left(
        Failure(code: FailureCode.deleteAccount, message: error.toString()),
      );
    }
  }
}
