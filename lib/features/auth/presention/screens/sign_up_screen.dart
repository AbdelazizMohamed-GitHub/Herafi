import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:herafi_app/core/app/router/hearfi_routes.dart';
import 'package:herafi_app/core/app/utils/l10n_extension.dart';
import 'package:herafi_app/core/services/service_locator.dart';
import 'package:herafi_app/features/auth/domin/entity/user_entity.dart';
import 'package:herafi_app/features/auth/presention/cubits/auth_cubit.dart';
import 'package:herafi_app/features/auth/presention/widget/auth_appbar_widget.dart';
import 'package:herafi_app/features/auth/presention/widget/custom_sign_up_body_widget.dart';

import 'package:go_router/go_router.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key, this.user});

  final UserEntity? user;

  Future<void> _onBack(BuildContext context) async {
    final shouldExit = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.l10n.signUpExitTitle),
        content: Text(context.l10n.signUpExitMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(context.l10n.signUpExitContinue),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(context.l10n.signUpExitCancel),
          ),
        ],
      ),
    );

    if (shouldExit == true && context.mounted) {
      await context.read<AuthCubit>().signOut();
      if (context.mounted) context.go(HerafiRoutes.welcome);
    }
  }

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
      child:Builder(
        builder: (context) {
          return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, _) {
            if (didPop) return;
            _onBack(context);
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
      ) );
   
  }
}