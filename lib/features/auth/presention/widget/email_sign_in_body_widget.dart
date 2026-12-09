import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:herafi_app/core/app/failure/failure_localization.dart';
import 'package:herafi_app/core/app/router/hearfi_routes.dart';
import 'package:herafi_app/core/app/utils/app_validate.dart';
import 'package:herafi_app/core/app/utils/l10n_extension.dart';
import 'package:herafi_app/core/widget/custom_snakbar_widget.dart';
import 'package:herafi_app/core/widget/custom_text_form.dart';
import 'package:herafi_app/features/auth/presention/cubits/auth_cubit.dart';
import 'package:herafi_app/features/auth/presention/cubits/auth_state.dart';

class EmailSignInBodyWidget extends StatefulWidget {
  const EmailSignInBodyWidget({super.key});

  @override
  State<EmailSignInBodyWidget> createState() => _EmailSignInBodyWidgetState();
}

class _EmailSignInBodyWidgetState extends State<EmailSignInBodyWidget> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _hidePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    context.read<AuthCubit>().signInWithEmail(
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listenWhen: (_, state) =>
          state is EmailAuthSuccess || state is EmailAuthError,
      listener: (context, state) {
        if (state is EmailAuthError) {
          CustomSnackBarWidget.showToast(
            message: state.failure.localizedMessage(context),
            type: SnackBarType.error,
          );
        } else if (state is EmailAuthSuccess) {
          context.go(HerafiRoutes.home);
        }
      },
      builder: (context, state) {
        final isLoading = state is EmailAuthLoading;
        return Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(context.l10n.signInEmailLabel),
              const SizedBox(height: 4),
              CustomTextForm(
                textController: _emailController,
                pIcon: Icons.email_outlined,
                text: context.l10n.signInEmailHint,
                kType: TextInputType.emailAddress,
                validator: (value) => AppValidate.email(value, context.l10n),
              ),
              const SizedBox(height: 12),
              Text(context.l10n.signInPasswordLabel),
              const SizedBox(height: 4),
              CustomTextForm(
                textController: _passwordController,
                pIcon: Icons.lock_outline,
                text: context.l10n.signInPasswordHint,
                kType: TextInputType.visiblePassword,
                obscureText: _hidePassword,
                validator: (value) => value == null || value.isEmpty
                    ? context.l10n.validatorPasswordRequired
                    : null,
                sIcon: IconButton(
                  tooltip: _hidePassword
                      ? context.l10n.emailSignUpShowPassword
                      : context.l10n.emailSignUpHidePassword,
                  onPressed: () =>
                      setState(() => _hidePassword = !_hidePassword),
                  icon: Icon(
                    _hidePassword ? Icons.visibility : Icons.visibility_off,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: isLoading ? null : _submit,
                child: isLoading
                    ? const SizedBox.square(
                        dimension: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(context.l10n.signInEmailSubmit),
              ),
              TextButton(
                onPressed: isLoading
                    ? null
                    : () => context.go(HerafiRoutes.emailSignUp),
                child: Text(context.l10n.signInCreateAccountWithEmail),
              ),
            ],
          ),
        );
      },
    );
  }
}
