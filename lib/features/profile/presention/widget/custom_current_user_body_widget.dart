import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:elbalad_app/core/app/theme/app_colors.dart';
import 'package:elbalad_app/core/router/app_routes.dart';
import 'package:elbalad_app/core/app/theme/app_style.dart';
import 'package:elbalad_app/core/widget/custom_error_widget.dart';
import 'package:elbalad_app/core/widget/custom_loading_widget.dart';
import 'package:elbalad_app/core/widget/custom_snakbar_widget.dart';
import 'package:elbalad_app/core/widget/cutom_button.dart';
import 'package:elbalad_app/features/profile/presention/cubit/profile_cubit.dart';
import 'package:elbalad_app/features/profile/presention/cubit/profile_state.dart';
import 'package:elbalad_app/features/profile/presention/widget/custom_provider_data_widget.dart';

class CustomCurrentUserBodyWidget extends StatelessWidget {
  const CustomCurrentUserBodyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      // الـ UI يتبني بس لحالات تحميل البروفايل، حالات المسح بتتسمع في الـ listener
      buildWhen: (_, state) =>
          state is GetProfileDataLoading ||
          state is ProfileError ||
          state is ProfileLoaded,
      listener: (context, state) {
        if (state is ProfileError) {
          CustomSnackBarWidget.showToast(
            message: state.failure.message.toString(),
            type: SnackBarType.error,
          );
        }
      },
      builder: (context, state) {
        if (state is GetProfileDataLoading) {
          return const Center(child: CustomLoadingWidget());
        }

        if (state is ProfileError) {
          return CustomErrorWidget(
            errorMessage: state.failure.message.toString(),
            onRetry: () => context.read<ProfileCubit>().getProviderData(),
          );
        }

        if (state is ProfileLoaded) {
          return SingleChildScrollView(
            child: Column(
              children: [
                CustomProviderDataWidget(serviceProvider: state.elBald),

                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Column(
                    children: [
                      CustomButton(
                        onPressed: () => context.push(
                          AppRoutes.editProfile,
                          extra: state.elBald,
                        ),
                        icon: Icons.edit,
                        text: 'تعديل الملف الشخصي',
                        color: AppColors.primaryColor,
                        textStyle: AppStyles.text20RegularWhite,
                        iconColor: Colors.white,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 24),
              ],
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
