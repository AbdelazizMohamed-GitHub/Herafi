import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:herafi_app/core/app/failure/failure_localization.dart';
import 'package:herafi_app/core/app/router/hearfi_routes.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';
import 'package:herafi_app/core/app/utils/app_validate.dart';
import 'package:herafi_app/core/app/utils/l10n_extension.dart';
import 'package:herafi_app/core/widget/custom_snakbar_widget.dart';
import 'package:herafi_app/core/widget/custom_text_form.dart';
import 'package:herafi_app/features/auth/presention/cubits/auth_cubit.dart';
import 'package:herafi_app/features/auth/presention/cubits/auth_state.dart';
import 'package:herafi_app/features/auth/presention/widget/custom_sign_in_body_widget.dart';

class EmailSignUpBodyWidget extends StatefulWidget {
  const EmailSignUpBodyWidget({super.key});

  @override
  State<EmailSignUpBodyWidget> createState() => _EmailSignUpBodyWidgetState();
}

class _EmailSignUpBodyWidgetState extends State<EmailSignUpBodyWidget> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _hidePassword = true;
  bool _hideConfirmPassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    context.read<AuthCubit>().signUpWithEmail(
      name: _nameController.text.trim(),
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
          context.go(HerafiRoutes.signUp, extra: state.user);
        }
      },
      builder: (context, state) {
        final isLoading = state is EmailAuthLoading;
        return Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _fieldLabel(context.l10n.signUpNameLabel),
              CustomTextForm(
                textController: _nameController,
                pIcon: Icons.person,
                text: context.l10n.signUpNameHint,
                kType: TextInputType.name,
                validator: (value) => AppValidate.name(value, context.l10n),
              ),
              const SizedBox(height: 12),
              _fieldLabel(context.l10n.emailSignUpEmailLabel),
              CustomTextForm(
                textController: _emailController,
                pIcon: Icons.email_outlined,
                text: context.l10n.emailSignUpEmailHint,
                kType: TextInputType.emailAddress,
                validator: (value) => AppValidate.email(value, context.l10n),
              ),
              const SizedBox(height: 12),
              _fieldLabel(context.l10n.emailSignUpPasswordLabel),
              CustomTextForm(
                textController: _passwordController,
                pIcon: Icons.lock_outline,
                text: context.l10n.emailSignUpPasswordHint,
                kType: TextInputType.visiblePassword,
                obscureText: _hidePassword,
                validator: (value) => AppValidate.password(value, context.l10n),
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
              const SizedBox(height: 12),
              _fieldLabel(context.l10n.emailSignUpConfirmPasswordLabel),
              CustomTextForm(
                textController: _confirmPasswordController,
                pIcon: Icons.lock_outline,
                text: context.l10n.emailSignUpConfirmPasswordHint,
                kType: TextInputType.visiblePassword,
                obscureText: _hideConfirmPassword,
                validator: (value) => AppValidate.confirmPassword(
                  value,
                  _passwordController.text,
                  context.l10n,
                ),
                sIcon: IconButton(
                  tooltip: _hideConfirmPassword
                      ? context.l10n.emailSignUpShowPassword
                      : context.l10n.emailSignUpHidePassword,
                  onPressed: () => setState(
                    () => _hideConfirmPassword = !_hideConfirmPassword,
                  ),
                  icon: Icon(
                    _hideConfirmPassword
                        ? Icons.visibility
                        : Icons.visibility_off,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: isLoading ? null : _submit,
                child: isLoading
                    ? const SizedBox.square(
                        dimension: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(context.l10n.emailSignUpSubmit),
              ),
              const SizedBox(height: 16),
              Text(context.l10n.commonOr, textAlign: TextAlign.center),
              const SizedBox(height: 8),
              const CustomSignInBodyWidget(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(context.l10n.emailSignUpAlreadyHaveAccount),
                  TextButton(
                    onPressed: isLoading
                        ? null
                        : () => context.push(HerafiRoutes.signIn),
                    child: Text(context.l10n.emailSignUpSignIn),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _fieldLabel(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 4),
    child: Text(text, style: HerafiStyles.text16Bold),
  );
}
