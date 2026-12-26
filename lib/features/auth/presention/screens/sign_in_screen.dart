import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:elbalad_app/core/router/app_routes.dart';
import 'package:elbalad_app/core/services/service_locator.dart';
import 'package:elbalad_app/core/widget/custom_snakbar_widget.dart';
import 'package:elbalad_app/features/auth/presention/cubits/email_password_cubit/email_and_password_cubit.dart';
import 'package:elbalad_app/features/auth/presention/cubits/email_password_cubit/email_and_password_state.dart';
import 'package:elbalad_app/features/auth/presention/cubits/google_cubit/google_cubit.dart';
import 'package:elbalad_app/features/auth/presention/cubits/google_cubit/google_state.dart';
import 'package:elbalad_app/features/auth/presention/widget/custom_signin_body.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<EmailAndPasswordCubit>()),
        BlocProvider(create: (_) => getIt<GoogleCubit>()),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<EmailAndPasswordCubit, EmailAndPasswordState>(
            listener: (context, state) {
              if (state is EmailAndPasswordLoginSuccess) {
                context.go(AppRoutes.home);
              } else if (state is EmailAndPasswordFailure) {
                CustomSnackBarWidget.showToast(
                  message: state.failure.message.toString(),
                );
              }
            },
          ),
          BlocListener<GoogleCubit, GoogleState>(
            listener: (context, state) {
              if (state is GoogleLoginSuccess) {
                context.go(AppRoutes.home);
              } else if (state is GoogleFailure) {
                print("${state.failure.message.toString()}");
                CustomSnackBarWidget.showToast(
                  type: SnackBarType.error,
                  message: state.failure.message.toString(),
                );
              }
            },
          ),
        ],
        child: BlocBuilder<EmailAndPasswordCubit, EmailAndPasswordState>(
          builder: (context, emailState) {
            return BlocBuilder<GoogleCubit, GoogleState>(
              builder: (context, googleState) {
                final isgoogleLoading = googleState is GoogleLoading;
                final isEmailLoading = emailState is EmailAndPasswordLoading;

                return CustomSignInBody(
                  isgoogleLoading: isgoogleLoading,
                  isEmailLoading: isEmailLoading,
                );
              },
            );
          },
        ),
      ),
    );
  }
}
