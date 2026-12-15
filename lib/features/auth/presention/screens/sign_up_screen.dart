import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:herafi_app/core/app/router/hearfi_routes.dart';
import 'package:herafi_app/core/services/service_locator.dart';
import 'package:herafi_app/core/widget/custom_snakbar_widget.dart';
import 'package:herafi_app/features/auth/presention/cubits/email_password_cubit/email_and_password_cubit.dart';
import 'package:herafi_app/features/auth/presention/cubits/email_password_cubit/email_and_password_state.dart';
import 'package:herafi_app/features/auth/presention/cubits/google_cubit/google_cubit.dart';
import 'package:herafi_app/features/auth/presention/cubits/google_cubit/google_state.dart';
import 'package:herafi_app/features/auth/presention/screens/widget/custom_signup_body.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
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
              if (state is EmailAndPasswordSignUpSuccess) {
                context.go(HerafiRoutes.home);
              } else if (state is EmailAndPasswordFailure) {
                CustomSnackBarWidget.showToast(
                  message: state.failure.message.toString(),
                );
              }
               else if (state is EmailAndPasswordLoading) {
                customSnackbarloadingwidget(
                  context: context,
                  message: 'جاري انشاء الحساب',
                );
              }
            },
          ),
          BlocListener<GoogleCubit, GoogleState>(
            listener: (context, state) {
              if (state is GoogleSignUpSuccess) {
                context.go(HerafiRoutes.home);
              } else if (state is GoogleFailure) {
                CustomSnackBarWidget.showToast(
                  type: SnackBarType.error,
                  message: state.failure.message.toString(),
                );
              } else if (state is GoogleLoading) {
                customSnackbarloadingwidget(
                  context: context,
                  message: 'جاري انشاء الحساب',
                );
              }
            },
          ),
        ],
        child: BlocBuilder<EmailAndPasswordCubit, EmailAndPasswordState>(
          builder: (context, emailState) {
            return BlocBuilder<GoogleCubit, GoogleState>(
              builder: (context, googleState) {
                final isLoading =
                    emailState is EmailAndPasswordLoading ||
                    googleState is GoogleLoading;

                return CustomSignUpBody(isLoading: isLoading);
              },
            );
          },
        ),
      ),
    );
  }
}
