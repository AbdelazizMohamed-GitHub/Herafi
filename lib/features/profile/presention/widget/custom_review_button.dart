import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/core/app/funcation/funcation.dart';
import 'package:herafi_app/core/app/utils/l10n_extension.dart';
import 'package:herafi_app/core/app/theme/herafi_colors.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';
import 'package:herafi_app/core/widget/cutom_button.dart';

import 'package:herafi_app/features/profile/presention/cubit/profile_cubit.dart';
import 'package:herafi_app/features/profile/presention/cubit/profile_state.dart';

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
      return const Center(child: CircularProgressIndicator());
    }

    // 2. Error
    if (state is ProfileError) {
      return CustomButton(
        onPressed: () {
          context.read<ProfileCubit>().checkHerafiReview(
            herafiId: serviceProvider.id,
          );
        },
        text: context.l10n.profileRetryButton,
        color: AppColors.goldColor,
        textStyle: HerafiStyles.text20Black.copyWith(color: Colors.black),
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
          text: context.l10n.profileReviewedButton,
          iconColor: Colors.white,
          color: Theme.of(context).colorScheme.primary,
          textStyle: HerafiStyles.text16BoldWhite,
          icon: Icons.check_circle_outline,
        );
      }

      return CustomButton(
        onPressed: () =>
            HerafiFunctions.openReviewSheet(context, serviceProvider.id),
        text: context.l10n.profileAddReviewButton,
        color: AppColors.goldColor,
        textStyle: HerafiStyles.text20Black.copyWith(color: Colors.black),
        icon: Icons.edit_outlined,
      );
    }
    return const SizedBox.shrink();
  }
}
