import 'package:dartz/dartz.dart';
import 'package:herafi_app/core/app/failure/herafi_failure.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';

abstract class HomeRepo {
  Future<Either<Failure, List<ServiceProviderModel>>> getHomeData({
    required String category,
  });
}
