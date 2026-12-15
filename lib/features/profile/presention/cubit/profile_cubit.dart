import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/features/auth/domin/repo/auth_repo.dart';
import 'package:herafi_app/features/profile/domin/repo/profile_repo.dart';
import 'package:herafi_app/features/profile/presention/cubit/profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit({required this.profileRepo, required this.authRepo})
    : super(ProfileInitial());

  final ProfileRepo profileRepo;
  final AuthRepo authRepo;

  Future<void> getHerafiData() async {
    emit(GetProfileDataLoading());
    final result = await profileRepo.getHerafiData();
    result.fold(
      (failure) => emit(ProfileError(failure: failure)),
      (herafi) => emit(ProfileLoaded(herafi: herafi)),
    );
  }

  /// بتجيب حالة التقييم بس لحرفي تاني، والبيانات نفسها جاية من الباراميتر
  Future<void> checkHerafiReview({required String herafiId}) async {
    emit(CheckUserReviewedLoading(herafiId: herafiId));

    final result = await profileRepo.hasUserReviewed(herafiId: herafiId);

    result.fold(
      (failure) {
        emit(ProfileError(failure: failure));
      },
      (hasReviewed) {
        emit(CheckUserReviewedLoaded(isReviewed: hasReviewed));
      },
    );
  }

  Future<void> getHerafiById({required String herafiId}) async {
    final herafiResult = await profileRepo.getHerafiById(herafiId: herafiId);
    herafiResult.fold((failure) => emit(ProfileError(failure: failure)), (
      herafi,
    ) {
      emit(ProfileLoaded(herafi: herafi));
    });
  }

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
        // إرسال نجاح إضافة التقييم
        emit(AddReviewSuccess());

        // تحديث بيانات الحرفي
        final herafiResult = await profileRepo.getHerafiById(
          herafiId: herafiId,
        );

        herafiResult.fold(
          (failure) => emit(ProfileError(failure: failure)),
          (updatedHerafi) => emit(
            CheckUserReviewedLoaded(herafi: updatedHerafi, isReviewed: true),
          ),
        );
      },
    );
  }

  Future<void> updateProfileData({
    required ServiceProviderModel herafi,
    Uint8List? selectedImage,
  }) async {
    emit(UpdateProfileDataLoading());
    final result = await profileRepo.updateProfileData(
      herafi: herafi,
      selectedImage: selectedImage,
    );
    result.fold(
      (failure) => emit(ProfileError(failure: failure)),
      (_)async =>await getHerafiData(),
    );
  }

  Future<void> userLogout() async {
    final result = await authRepo.signOut();
    result.fold(
      (failure) => emit(ProfileError(failure: failure)),
      (_) => emit(ProfileLoggedOut()),
    );
  }

  Future<void> deleteAccount() async {
    emit(AccountDeletLoading());
    final result = await profileRepo.deleteAccount();
    result.fold((failure) {
      print("Error ${failure.message}");
      emit(ProfileError(failure: failure));
    }, (_) => emit(AccountDeleted()));
  }
}
