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

class CheckUserReviewedLoading extends ProfileState {
  final String herafiId;

  CheckUserReviewedLoading({required this.herafiId});
}

class CheckUserReviewedLoaded extends ProfileState {
  final bool isReviewed;
  final HerafiModel? herafi;
  CheckUserReviewedLoaded({required this.isReviewed, this.herafi});
}
class AddReviewLoading extends ProfileState {}
class AddReviewSuccess extends ProfileState {}



class ProfileError extends ProfileState {
  final Failure failure;

  ProfileError({required this.failure});
}

class ProfileLoggedOut extends ProfileState {}
