import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:herafi_app/core/app/router/hearfi_routes.dart';
import 'package:herafi_app/core/app/theme/herafi_colors.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';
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
            message: state.failure.message,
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
        final isLoading = state is AuthLoading;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'سجّل الدخول باستخدام Google',
              textAlign: TextAlign.center,
              style: HerafiStyles.text20Black,
            ),
            const SizedBox(height: 24),
            OutlinedButton.icon(
              onPressed: isLoading
                  ? null
                  : () => context.read<AuthCubit>().signInWithGoogle(),
              icon: isLoading
                  ? const SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: HerafiColors.goldColor,
                      ),
                    )
                  : const Icon(Icons.login, color: HerafiColors.darkBlueColor),
              label: Text(
                isLoading ? 'جارٍ تسجيل الدخول...' : 'المتابعة باستخدام Google',
                style: HerafiStyles.text16BlackBold,
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: HerafiColors.darkBlueColor,
                side: const BorderSide(color: HerafiColors.darkBlueColor),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          
             
          ],
        );
      },
    );
  }
}
