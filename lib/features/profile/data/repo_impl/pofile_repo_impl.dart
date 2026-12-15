import 'dart:typed_data';
import 'dart:async';
import 'dart:developer' as developer;
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:herafi_app/core/app/failure/herafi_failure.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart'
    show ServiceProviderModel;
import 'package:herafi_app/core/app/model/user_model.dart';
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
Future<Either<Failure, UserModel>> getClientData() async {
  try {
    final userModel = await userService.getClientData();

    if (userModel != null) {
      return Right(userModel);
    }

    return const Left(
      Failure(message: 'معرفناش نجيب بيانات حساب العميل'),
    );
  } on FirebaseAuthException catch (e) {
    return Left(Failure.fromCode(e.code));
  } catch (e) {
    return Left(Failure(message: e.toString()));
  }
}
@override
Future<Either<Failure, ServiceProviderModel>> getProviderData() async {
  try {
    final providerModel = await userService.getProviderData();

    if (providerModel != null) {
      return Right(providerModel);
    }

    return const Left(
      Failure(message: 'معرفناش نجيب بيانات مقدم الخدمة'),
    );
  } on FirebaseAuthException catch (e) {
    return Left(Failure(message: e.toString()));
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
      return const Left(Failure(message: 'لم يتم العثور على معرف المستخدم'));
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
      return const Left(Failure(message: ' فشل التحقق من بيانات التقييم'));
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
  Future<Either<Failure, void>> updateClientProfile({
  required UserModel user,
  Uint8List? selectedImage,
}) async {
  if (!await _hasInternetConnection()) {
    return const Left(
      Failure(message: 'اتأكد من الاتصال بالإنترنت'),
    );
  }

  try {
    await userService.updateClientProfile(
      user: user,
      selectedImage: selectedImage,
    );

    return const Right(null);
  } on FirebaseException catch (e) {
    return Left(Failure.fromCode(e.code));
  } catch (e) {
    return Left(Failure(message: e.toString()));
  }
}

@override
  Future<Either<Failure, void>> updateProviderProfile({
  required ServiceProviderModel provider,
  Uint8List? selectedImage,
}) async {
  if (!await _hasInternetConnection()) {
    return const Left(
      Failure(message: 'اتأكد من الاتصال بالإنترنت'),
    );
  }

  try {
    await userService.updateProviderProfile(
      provider: provider,
      selectedImage: selectedImage,
    );

    return const Right(null);
  } on FirebaseException catch (e) {
    return Left(Failure.fromCode(e.code));
  } catch (e) {
    return Left(Failure(message: e.toString()));
  }
}

  @override
  Future<Either<Failure, void>> deleteAccount() async {
    if (!await _hasInternetConnection()) {
      return const Left(Failure(message: 'اتأكد من الاتصال بالإنترنت'));
    }
    try {
      await userService.deleteUserData();
    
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
        Failure( message: 'حدث خطأ'),
      );
    }
  }
}
