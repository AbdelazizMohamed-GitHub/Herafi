import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:herafi_app/core/app/failure/herafi_failure.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/core/app/model/user_model.dart';
import 'package:herafi_app/features/profile/domin/model/review_model.dart';

abstract class ProfileRepo {
  Future<Either<Failure, void>> deleteAccount();

Future<Either<Failure, UserModel>> getClientData();

Future<Either<Failure, ServiceProviderModel>> getProviderData();

  Future<Either<Failure, ServiceProviderModel>> getHerafiById({
    required String herafiId,
  });

  Future<Either<Failure, List<ReviewModel>>> getReviews({
    required String herafiId,
  });

  Future<Either<Failure, bool>> hasUserReviewed({required String herafiId});

  Future<Either<Failure, bool>> addReview({
    required String herafiId,
    required String userId,
    required String userName,
    required int rating,
    required String comment,
  });

 Future<Either<Failure, void>> updateClientProfile({
    required UserModel user,
    Uint8List? selectedImage,
  });

  Future<Either<Failure, void>> updateProviderProfile({
    required ServiceProviderModel provider,
    Uint8List? selectedImage,
  });
}
