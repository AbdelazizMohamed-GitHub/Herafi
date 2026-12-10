import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:herafi_app/core/app/router/hearfi_routes.dart';
import 'package:herafi_app/core/app/theme/herafi_colors.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';
import 'package:herafi_app/core/app/failure/failure_localization.dart';
import 'package:herafi_app/core/app/utils/l10n_extension.dart';
import 'package:herafi_app/core/constant/assets/app_image.dart';
import 'package:herafi_app/core/widget/custom_snakbar_widget.dart';
import 'package:herafi_app/features/auth/presention/cubits/auth_cubit.dart';
import 'package:herafi_app/features/auth/presention/cubits/auth_state.dart';

class CustomSignInBodyWidget extends StatelessWidget {
  const CustomSignInBodyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthError) {
          CustomSnackBarWidget.showToast(
            message: state.failure.localizedMessage(context),
            type: SnackBarType.error,
          );
        }
        if (state is AuthSuccess) {
          context.go(
            state.profileCompleted ? HerafiRoutes.home : HerafiRoutes.signUp,
            extra: state.profileCompleted ? null : state.user,
          );
        }
      },
      builder: (context, state) {
        final isLoading = state is AuthLoading || state is EmailAuthLoading;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Text(
            //   context.l10n.signInWithGoogle,
            //   textAlign: TextAlign.center,
            //   style: HerafiStyles.text20Bold,
            // ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: isLoading
                  ? null
                  : () => context.read<AuthCubit>().signInWithGoogle(),
              icon: isLoading
                  ? const SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.goldColor,
                      ),
                    )
                  : Image.asset(AppImage.google),
              label: Text(
                isLoading
                    ? context.l10n.signInLoading
                    : context.l10n.signInGoogleContinue,
                style: HerafiStyles.text16Bold,
              ),
            ),
          ],
        );
      },
    );
  }
}
