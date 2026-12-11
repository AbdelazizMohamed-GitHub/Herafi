import 'package:herafi_app/core/app/failure/herafi_failure.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';

class ProfileState {}

class ProfileInitial extends ProfileState {}

class GetProfileDataLoading extends ProfileState {}

class UpdateProfileDataLoading extends ProfileState {}

class ProfileLoaded extends ProfileState {
  final ServiceProviderModel herafi;

  ProfileLoaded({required this.herafi});
}

class CheckUserReviewedLoading extends ProfileState {
  final String herafiId;

  CheckUserReviewedLoading({required this.herafiId});
}

class CheckUserReviewedLoaded extends ProfileState {
  final bool isReviewed;
  final ServiceProviderModel? herafi;
  CheckUserReviewedLoaded({required this.isReviewed, this.herafi});
}

class AddReviewLoading extends ProfileState {}

class AddReviewSuccess extends ProfileState {}

class AccountDeletLoading extends ProfileState {}
class AccountDeleted extends ProfileState {}

class DeleteAccountError extends ProfileState {
  final Failure failure;

  DeleteAccountError({required this.failure});
}

class ProfileError extends ProfileState {
  final Failure failure;

  ProfileError({required this.failure});
}

class ProfileLoggedOut extends ProfileState {}
