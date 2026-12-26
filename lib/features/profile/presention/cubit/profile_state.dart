import 'package:elbalad_app/core/app/failure/app_failure.dart';
import 'package:elbalad_app/core/app/model/service_provider_model.dart';
import 'package:elbalad_app/core/app/model/user_model.dart';

abstract class ProfileState {}

// ==================== General ====================

class ProfileInitial extends ProfileState {}

class GetProfileDataLoading extends ProfileState {}

class UpdateProfileDataLoading extends ProfileState {}

// ==================== Client Profile ====================

class ClientProfileLoaded extends ProfileState {
  final UserModel user;

  ClientProfileLoaded({required this.user});
}

// ==================== Provider Profile ====================

class ProfileLoaded extends ProfileState {
  final ServiceProviderModel elBald;

  ProfileLoaded({required this.elBald});
}

// ==================== Reviews ====================

class CheckUserReviewedLoading extends ProfileState {
  final String providerId;

  CheckUserReviewedLoading({required this.providerId});
}

class CheckUserReviewedLoaded extends ProfileState {
  final bool isReviewed;
  final ServiceProviderModel? elBald;

  CheckUserReviewedLoaded({required this.isReviewed, this.elBald});
}

class AddReviewLoading extends ProfileState {}

class AddReviewSuccess extends ProfileState {}

// ==================== Error ====================

class ProfileError extends ProfileState {
  final AppFailure failure;

  ProfileError({required this.failure});
}
