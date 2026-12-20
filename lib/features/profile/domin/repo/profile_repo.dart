import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:herafi_app/core/app/failure/app_failure.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/core/app/model/user_model.dart';
import 'package:herafi_app/features/profile/domin/model/review_model.dart';

abstract class ProfileRepo {
  Future<Either<AppFailure, void>> deleteAccount();

  Future<Either<AppFailure, UserModel>> getClientData();

  Future<Either<AppFailure, ServiceProviderModel>> getProviderData();

  Future<Either<AppFailure, ServiceProviderModel>> getHerafiById({
    required String providerId,
  });

  Future<Either<AppFailure, List<ReviewModel>>> getReviews({
    required String providerId,
  });

  Future<Either<AppFailure, bool>> hasUserReviewed({
    required String providerId,
  });

  Future<Either<AppFailure, bool>> addReview({
    required String providerId,
    required String userId,
    required String userName,
    required int rating,
    required String comment,
  });

  Future<Either<AppFailure, void>> updateClientProfile({
    required UserModel user,
    Uint8List? selectedImage,
  });

  Future<Either<AppFailure, void>> updateProviderProfile({
    required ServiceProviderModel provider,
    Uint8List? selectedImage,
  });
}
