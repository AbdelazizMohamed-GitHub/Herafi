import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:herafi_app/core/services/service_locator.dart';
import 'package:herafi_app/core/app/utils/l10n_extension.dart';
import 'package:herafi_app/features/auth/presention/cubits/auth_cubit.dart';
import 'package:herafi_app/features/auth/presention/widget/auth_appbar_widget.dart';
import 'package:herafi_app/features/auth/presention/widget/email_sign_up_body_widget.dart';

class EmailSignUpScreen extends StatelessWidget {
  const EmailSignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<AuthCubit>(),
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            AuthAppBarWidget(appbarTitle: context.l10n.signUpTitle),
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: EmailSignUpBodyWidget(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
