import 'dart:async';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:elBalad_app/core/app/failure/app_failure.dart';
import 'package:elBalad_app/core/app/model/service_provider_model.dart';
import 'package:elBalad_app/core/app/constant/data/app_list.dart';
import 'package:elBalad_app/core/services/herfa_service.dart';
import 'package:elBalad_app/features/home/domin/repo/home_repo.dart';

class HomeRepoImpl implements HomeRepo {
  final HomeService herfaService;
  HomeRepoImpl({required this.herfaService});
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
  Future<Either<AppFailure, List<ServiceProviderModel>>> getHomeData({
    required Sector sector,
    required String category,
  }) async {
    if (!await _hasInternetConnection()) {
      return const Left(
        AppFailure(message: 'لا يوجد اتصال بالإنترنت', isNoInternet: true),
      );
    }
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
