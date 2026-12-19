import 'package:dartz/dartz.dart';
import 'package:herafi_app/core/app/failure/app_failure.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/core/app/constant/data/app_list.dart';

abstract class HomeRepo {
  Future<Either<AppFailure, List<ServiceProviderModel>>> getHomeData({
    required Sector sector,
    required String category,
  });
}
