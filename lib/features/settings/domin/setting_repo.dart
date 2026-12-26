import 'package:dartz/dartz.dart';
import 'package:elbalad_app/core/app/failure/app_failure.dart';

abstract class SettingRepo {
  Future<Either<AppFailure, void>> deleteAccount();

  Future<Either<AppFailure, void>> signOut();
}
