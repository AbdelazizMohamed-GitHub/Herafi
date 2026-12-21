import 'dart:typed_data';
import 'dart:async';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:herafi_app/core/app/failure/app_failure.dart';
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
  Future<Either<AppFailure, UserModel>> getClientData() async {
    try {
      final userModel = await userService.getClientData();

      if (userModel != null) {
        return Right(userModel);
      }

      return const Left(AppFailure(message: 'معرفناش نجيب بيانات حساب العميل'));
    } on FirebaseAuthException catch (e) {
      return Left(AppFailure.fromCode(e.code));
    } catch (e) {
      return Left(AppFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<AppFailure, ServiceProviderModel>> getProviderData() async {
     if (!await _hasInternetConnection()) {
      return const Left(AppFailure(message: 'اتأكد من الاتصال بالإنترنت'));
    }
    try {
      final providerModel = await userService.getProviderData();

      if (providerModel != null) {
        return Right(providerModel);
      }

      return const Left(AppFailure(message: 'معرفناش نجيب بيانات مقدم الخدمة'));
    } on FirebaseAuthException catch (e) {
      return Left(AppFailure(message: e.toString()));
    } catch (e) {
      return Left(AppFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<AppFailure, ServiceProviderModel>> getHerafiById({
    required String providerId,
  }) async {
    try {
      final herafi = await userService.getHerafiById(providerId: providerId);
      if (herafi != null) {
        return Right(herafi);
      }
      return const Left(AppFailure(message: 'لم يتم العثور على معرف المستخدم'));
    } on FirebaseAuthException catch (e) {
      return Left(AppFailure.fromCode(e.code));
    } catch (e) {
      return Left(AppFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<AppFailure, List<ReviewModel>>> getReviews({
    required String providerId,
  }) async {
    try {
      final reviews = await userService.getReviews(providerId: providerId);
      return Right(reviews);
    } on FirebaseException catch (e) {
      return Left(AppFailure.fromCode(e.code));
    } catch (e) {
      return Left(AppFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<AppFailure, bool>> hasUserReviewed({
    required String providerId,
  }) async {
    try {
      final hasReviewed = await userService.hasUserReviewed(
        providerId: providerId,
      );
      return Right(hasReviewed);
    } on FirebaseException catch (e) {
      return Left(AppFailure.fromCode(e.code));
    } catch (e) {
      return Left(AppFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<AppFailure, bool>> addReview({
    required String providerId,
    required String userId,
    required String userName,
    required int rating,
    required String comment,
  }) async {
    if (providerId.isEmpty || userId.isEmpty) {
      return const Left(AppFailure(message: ' فشل التحقق من بيانات التقييم'));
    }

    try {
      await userService.addReview(
        providerId: providerId,
        userId: userId,
        userName: userName,
        rating: rating,
        comment: comment,
      );
      return const Right(true);
    } on FirebaseException catch (e) {
      return Left(AppFailure.fromCode(e.code));
    } catch (e) {
      return Left(AppFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<AppFailure, void>> updateClientProfile({
    required UserModel user,
    Uint8List? selectedImage,
  }) async {
    if (!await _hasInternetConnection()) {
      return const Left(AppFailure(message: 'اتأكد من الاتصال بالإنترنت'));
    }

    try {
      await userService.updateClientProfile(
        user: user,
        selectedImage: selectedImage,
      );

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(AppFailure.fromCode(e.code));
    } catch (e) {
      return Left(AppFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<AppFailure, void>> updateProviderProfile({
    required ServiceProviderModel provider,
    Uint8List? selectedImage,
  }) async {
    if (!await _hasInternetConnection()) {
      return const Left(AppFailure(message: 'اتأكد من الاتصال بالإنترنت'));
    }

    try {
      await userService.updateProviderProfile(
        provider: provider,
        selectedImage: selectedImage,
      );

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(AppFailure.fromCode(e.code));
    } catch (e) {
      return Left(AppFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<AppFailure, void>> deleteAccount() async {
    if (!await _hasInternetConnection()) {
      return const Left(AppFailure(message: 'اتأكد من الاتصال بالإنترنت'));
    }
    try {
      await userService.deleteUserData();
      return const Right(null);
    } on StateError catch (e) {
      if (e.message == 'requires_recent_login') {
        return Left(AppFailure(message: 'يلزم تأكيد الهوية أولًا'));
      }
      return Left(AppFailure(message: e.message));
    } on FirebaseAuthException catch (e) {
      return Left(AppFailure(message: e.message ?? 'حدث خطأ'));
    } catch (e) {
      return Left(AppFailure(message: e.toString()));
    }
  }
}
