import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:herafi_app/core/app/utils/l10n_extension.dart';
import 'package:herafi_app/core/app/di/service_locator.dart';
import 'package:herafi_app/features/auth/domin/entity/user_entity.dart';
import 'package:herafi_app/features/auth/presention/cubits/auth_cubit.dart';
import 'package:herafi_app/features/auth/presention/widget/auth_appbar_widget.dart';
import 'package:herafi_app/features/auth/presention/widget/custom_sign_up_body_widget.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key, this.user});

  final UserEntity? user;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final cubit = getIt<AuthCubit>();
        final authenticatedUser = user;
        if (authenticatedUser != null) {
          cubit.setAuthenticatedUser(authenticatedUser);
        }
        return cubit;
      },
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            AuthAppBarWidget(appbarTitle: context.l10n.signUpTitle),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 20,
                ),
                child: CustomSignUpBodyWidget(user: user),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
