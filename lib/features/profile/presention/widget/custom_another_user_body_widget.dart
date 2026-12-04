import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/core/widget/custom_snakbar_widget.dart';
import 'package:herafi_app/features/profile/presention/cubit/profile_cubit.dart';
import 'package:herafi_app/features/profile/presention/cubit/profile_state.dart';
import 'package:herafi_app/features/profile/presention/widget/custom_herafi_data_widget.dart';
import 'package:herafi_app/features/profile/presention/widget/custom_review_button.dart';

class CustomAnotherUserBodyWidget extends StatelessWidget {
  const CustomAnotherUserBodyWidget({super.key, required this.herafi});

  final ServiceProviderModel herafi;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state is ProfileError) {
          CustomSnackBarWidget.showToast(
            message: state.failure.message,
            type: SnackBarType.error,
          );
        }
      },

      buildWhen: (previous, current) {
        return (current is CheckUserReviewedLoading) ||
            (current is CheckUserReviewedLoaded) ||
            (current is ProfileError);
      },

      builder: (context, state) {
        return SingleChildScrollView(
          child: Column(
            children: [
              CustomHerafiDataWidget(herafi: herafi),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 16,
                ),
                child: CustomReviewButton(state: state, herafi: herafi),
              ),
            ],
          ),
        );
      },
    );
  }
}
