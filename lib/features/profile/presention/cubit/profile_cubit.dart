import 'dart:typed_data';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:herafi_app/core/app/failure/app_failure.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/core/app/model/user_model.dart';
import 'package:herafi_app/features/auth/domin/repo/auth_repo.dart';
import 'package:herafi_app/features/profile/domin/repo/profile_repo.dart';
import 'package:herafi_app/features/profile/presention/cubit/profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit({required this.profileRepo, required this.authRepo})
    : super(ProfileInitial());

  final ProfileRepo profileRepo;
  final AuthRepo authRepo;

  // ==================== Get Profile Data ====================

  /// جلب بيانات العميل
  Future<void> getClientData() async {
    emit(GetProfileDataLoading());

    final result = await profileRepo.getClientData();

    result.fold(
      (failure) => emit(ProfileError(failure: failure)),
      (user) => emit(ClientProfileLoaded(user: user)),
    );
  }

  /// جلب بيانات مقدم الخدمة
  Future<void> getProviderData() async {
    emit(GetProfileDataLoading());

    final result = await profileRepo.getProviderData();

    result.fold(
      (failure) => emit(ProfileError(failure: failure)),
      (provider) => emit(ProfileLoaded(herafi: provider)),
    );
  }

  // ==================== Reviews ====================

  /// التحقق من أن المستخدم قيّم الحرفي
  Future<void> checkHerafiReview({required String providerId}) async {
    emit(CheckUserReviewedLoading(providerId: providerId));

    final result = await profileRepo.hasUserReviewed(providerId: providerId);

    result.fold((failure) => emit(ProfileError(failure: failure)), (
      hasReviewed,
    ) {
      emit(CheckUserReviewedLoaded(isReviewed: hasReviewed));
    });
  }

  /// جلب بيانات حرفي عن طريق ID
  Future<void> getProviderById({required String providerId}) async {
    final result = await profileRepo.getHerafiById(providerId: providerId);

    result.fold(
      (failure) => emit(ProfileError(failure: failure)),
      (herafi) => emit(ProfileLoaded(herafi: herafi)),
    );
  }

  /// إضافة تقييم لحرفي
  Future<void> addReview({
    required String providerId,
    required String userId,
    required String userName,
    required int rating,
    required String comment,
  }) async {
    emit(AddReviewLoading());

    final result = await profileRepo.addReview(
      providerId: providerId,
      userId: userId,
      userName: userName,
      rating: rating,
      comment: comment,
    );

    await result.fold<Future<void>>(
      (failure) async {
        emit(ProfileError(failure: failure));
      },
      (_) async {
        emit(AddReviewSuccess());
        final providerResult = await profileRepo.getHerafiById(
          providerId: providerId,
        );

        providerResult.fold(
          (failure) => emit(ProfileError(failure: failure)),
          (herafi) =>
              emit(CheckUserReviewedLoaded(isReviewed: true, herafi: herafi)),
        );
      },
    );
  }
  // ==================== Update Profile ====================

  /// تحديث بيانات العميل
  Future<void> updateClientProfile({
    required UserModel user,
    Uint8List? selectedImage,
  }) async {
    emit(UpdateProfileDataLoading());

    final result = await profileRepo.updateClientProfile(
      user: user,
      selectedImage: selectedImage,
    );

    await result.fold<Future<void>>(
      (failure) async {
        emit(ProfileError(failure: failure));
      },
      (_) async {
        await getClientData();
      },
    );
  }

  /// تحديث بيانات مقدم الخدمة
  Future<void> updateProviderProfile({
    required ServiceProviderModel provider,
    Uint8List? selectedImage,
  }) async {
    emit(UpdateProfileDataLoading());

    final result = await profileRepo.updateProviderProfile(
      provider: provider,
      selectedImage: selectedImage,
    );

    await result.fold<Future<void>>(
      (failure) async {
        emit(ProfileError(failure: failure));
      },
      (_) async {
        await getProviderData();
      },
    );
  }

  // ==================== Account ====================

  /// تسجيل الخروج
  
}
