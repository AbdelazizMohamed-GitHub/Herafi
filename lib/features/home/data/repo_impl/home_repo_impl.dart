import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:herafi_app/core/app/failure/app_failure.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/core/app/constant/data/app_list.dart';
import 'package:herafi_app/core/services/herfa_service.dart';
import 'package:herafi_app/features/home/domin/repo/home_repo.dart';

class HomeRepoImpl implements HomeRepo {
  final HomeService herfaService;
  HomeRepoImpl({required this.herfaService});

  @override
  Future<Either<AppFailure, List<ServiceProviderModel>>> getHomeData({
    required Sector sector,
    required String category,
  }) async {
    try {
      final list = await herfaService.getCategoryList(
        role: AccountType.provider,
        category: category,
        sector: sector,
      );
      return Right(list);
    } on FirebaseException catch (e) {
      return Left(AppFailure.fromCode(e.code));
    } catch (e) {
      return Left(AppFailure(message: e.toString()));
    }
  }
}
