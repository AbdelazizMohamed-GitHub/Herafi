import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:elBalad_app/core/app/model/service_provider_model.dart';
import 'package:elBalad_app/core/app/utils/app_functions.dart';
import 'package:elBalad_app/core/app/theme/app_colors.dart';
import 'package:elBalad_app/core/app/theme/app_style.dart';
import 'package:elBalad_app/core/widget/cutom_button.dart';

import 'package:elBalad_app/features/profile/presention/cubit/profile_cubit.dart';
import 'package:elBalad_app/features/profile/presention/cubit/profile_state.dart';

class CustomReviewButton extends StatelessWidget {
  const CustomReviewButton({
    super.key,
    required this.state,
    required this.serviceProvider,
  });

  final ProfileState state;
  final ServiceProviderModel serviceProvider;

  @override
  Widget build(BuildContext context) {
    // 1. Loading
    if (state is CheckUserReviewedLoading) {
      return CustomButton(
        onPressed: () {},
        text: "جاري التحقق من التقييم",
        color: AppColors.primaryColor,
        textStyle: AppStyles.text16BoldWhite,
        isLoading: true,
      );
    }

    // 2. Error
    if (state is ProfileError) {
      return CustomButton(
        onPressed: () {
          context.read<ProfileCubit>().checkHerafiReview(
            providerId: serviceProvider.id,
          );
        },
        text: 'إعادة المحاولة',
        color: AppColors.secondaryColor,
        textStyle: AppStyles.text20Bold.copyWith(color: Colors.black),
        icon: Icons.refresh,
      );
    }

    // 3. Loaded
    if (state is CheckUserReviewedLoaded) {
      final loadedState = state as CheckUserReviewedLoaded;
      final bool isReviewed = loadedState.isReviewed;

      if (isReviewed) {
        return CustomButton(
          onPressed: null,
          text: 'تم التقييم',
          iconColor: Colors.white,
          color: AppColors.primaryColor,
          textStyle: AppStyles.text16BoldWhite,
          icon: Icons.check_circle_outline,
        );
      }

      return CustomButton(
        onPressed: () =>
            AppFunctions.openReviewSheet(context, serviceProvider.id),
        text: 'أضف تقييم',
        color: AppColors.secondaryColor,
        textStyle: AppStyles.text20Bold.copyWith(color: Colors.black),
        icon: Icons.edit_outlined,
      );
    }
    return const SizedBox.shrink();
  }
}
