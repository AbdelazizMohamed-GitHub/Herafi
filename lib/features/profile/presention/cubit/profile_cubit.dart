import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/core/app/model/user_model.dart';
import 'package:herafi_app/features/auth/domin/repo/auth_repo.dart';
import 'package:herafi_app/features/profile/domin/repo/profile_repo.dart';
import 'package:herafi_app/features/profile/presention/cubit/profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit({
    required this.profileRepo,
    required this.authRepo,
  }) : super(ProfileInitial());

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

  /// للتوافق مع الشاشات القديمة
  @Deprecated('Use getProviderData() instead.')
  Future<void> getHerafiData() async {
    await getProviderData();
  }

  // ==================== Reviews ====================

  /// التحقق من أن المستخدم قيّم الحرفي
  Future<void> checkHerafiReview({
    required String herafiId,
  }) async {
    emit(CheckUserReviewedLoading(herafiId: herafiId));

    final result = await profileRepo.hasUserReviewed(
      herafiId: herafiId,
    );

    result.fold(
      (failure) => emit(ProfileError(failure: failure)),
      (hasReviewed) {
        emit(CheckUserReviewedLoaded(isReviewed: hasReviewed));
      },
    );
  }

  /// جلب بيانات حرفي عن طريق ID
  Future<void> getHerafiById({
    required String herafiId,
  }) async {
    final result = await profileRepo.getHerafiById(
      herafiId: herafiId,
    );

    result.fold(
      (failure) => emit(ProfileError(failure: failure)),
      (herafi) => emit(ProfileLoaded(herafi: herafi)),
    );
  }

  /// إضافة تقييم لحرفي
  Future<void> addReview({
    required String herafiId,
    required String userId,
    required String userName,
    required int rating,
    required String comment,
  }) async {
    emit(AddReviewLoading());

    final result = await profileRepo.addReview(
      herafiId: herafiId,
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

        // تحديث بيانات الحرفي بعد إضافة التقييم
        final herafiResult = await profileRepo.getHerafiById(
          herafiId: herafiId,
        );

        herafiResult.fold(
          (failure) => emit(ProfileError(failure: failure)),
          (updatedHerafi) {
            emit(
              CheckUserReviewedLoaded(
                herafi: updatedHerafi,
                isReviewed: true,
              ),
            );
          },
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
  Future<void> userLogout() async {
    final result = await authRepo.signOut();

    result.fold(
      (failure) => emit(ProfileError(failure: failure)),
      (_) => emit(ProfileLoggedOut()),
    );
  }

  /// حذف الحساب
  Future<void> deleteAccount() async {
    emit(AccountDeletLoading());

    final result = await profileRepo.deleteAccount();

    result.fold(
      (failure) {
        emit(ProfileError(failure: failure));
      },
      (_) {
        emit(AccountDeleted());
      },
    );
  }
}