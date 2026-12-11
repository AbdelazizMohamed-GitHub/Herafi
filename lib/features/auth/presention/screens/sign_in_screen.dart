import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';
import 'package:herafi_app/core/app/utils/l10n_extension.dart';
import 'package:herafi_app/core/services/service_locator.dart';
import 'package:herafi_app/features/auth/presention/cubits/auth_cubit.dart';
import 'package:herafi_app/features/auth/presention/widget/auth_appbar_widget.dart';
import 'package:herafi_app/features/auth/presention/widget/custom_sign_in_body_widget.dart';
import 'package:herafi_app/features/auth/presention/widget/email_sign_in_body_widget.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<AuthCubit>(),
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            AuthAppBarWidget(appbarTitle: context.l10n.signInTitle),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const EmailSignInBodyWidget(),
                    const SizedBox(height: 20),
                    Text(
                      context.l10n.commonOr,
                      style: HerafiStyles.text20Bold,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    const CustomSignInBodyWidget(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
