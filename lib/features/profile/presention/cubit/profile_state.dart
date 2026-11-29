import 'package:herafi_app/core/app/failure/herafi_failure.dart';
import 'package:herafi_app/core/app/model/herafi_model.dart';

class ProfileState {}

class ProfileInitial extends ProfileState {}

class GetProfileDataLoading extends ProfileState {}

class UpdateProfileDataLoading extends ProfileState {}

class ProfileLoaded extends ProfileState {
  final HerafiModel herafi;

  ProfileLoaded({required this.herafi});
}

class CheckUserReviewedLoading extends ProfileState {}

class CheckUserReviewedLoaded extends ProfileState {
  final bool isReviwed;
  final String herafiId;
  final HerafiModel? herafi;

  CheckUserReviewedLoaded({required this.isReviwed, required this.herafiId,  this.herafi});
}

class ProfileError extends ProfileState {
  final Failure failure;

  ProfileError({required this.failure});
}

class ProfileLoggedOut extends ProfileState {}
