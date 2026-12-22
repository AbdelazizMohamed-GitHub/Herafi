import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:elBalad_app/core/app/theme/app_colors.dart';
import 'package:elBalad_app/core/app/theme/app_style.dart';
import 'package:elBalad_app/core/app/utils/app_functions.dart';
import 'package:elBalad_app/core/router/app_routes.dart';
import 'package:elBalad_app/core/widget/custom_snakbar_widget.dart';
import 'package:elBalad_app/core/widget/cutom_button.dart';
import 'package:elBalad_app/features/settings/presention/cubit/accoun_setting_cubit.dart';
import 'package:elBalad_app/features/settings/presention/cubit/account_setting_state.dart';

class CustomAccountManagementWidget extends StatefulWidget {
  const CustomAccountManagementWidget({super.key});

  @override
  State<CustomAccountManagementWidget> createState() =>
      _CustomAccountManagementWidgetState();
}

class _CustomAccountManagementWidgetState
    extends State<CustomAccountManagementWidget> {
  AccountSettingCubit get _cubit => context.read<AccountSettingCubit>();

  Future<void> _confirmDeleteAccount() async {
    final cubit = _cubit;
    final confirmed = await AppFunctions.showConfirmDialog(
      context,
      title: 'حذف الحساب',
      message:
          'سيتم حذف حسابك وبياناتك نهائياً، ولن تتمكن من استعادتها. هل أنت متأكد؟',
      confirmText: 'حذف',
      isDestructive: true,
    );
    if (confirmed) cubit.deleteAccount();
  }

  Future<void> _reauthWithPassword() async {
    final cubit = _cubit;
    final password = await AppFunctions.showPasswordDialog(
      context,
      message: 'لحذف الحساب أدخل كلمة المرور الحالية.',
    );
    if (password != null && password.isNotEmpty) {
      cubit.reauthWithPasswordAndDelete(password);
    }
  }

  Future<void> _reauthWithGoogle() async {
    final cubit = _cubit;
    final confirmed = await AppFunctions.showConfirmDialog(
      context,
      title: 'تأكيد الهوية',
      message: 'لحذف الحساب نحتاج تسجيل الدخول بجوجل مرة أخرى.',
      confirmText: 'متابعة',
    );
    if (confirmed) cubit.reauthWithGoogleAndDelete();
  }

  void _onStateChanged(BuildContext context, AccountSettingState state) {
    if (state is AccountDeleted || state is AccountLoggedOut) {
      context.go(AppRoutes.welcome);
    } else if (state is AccountSettingFailure) {
      CustomSnackBarWidget.showToast(message: state.failure.message);
    } else if (state is AccountDeleteRequiresReauth) {
      state.isGoogle ? _reauthWithGoogle() : _reauthWithPassword();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AccountSettingCubit, AccountSettingState>(
      listener: _onStateChanged,
      builder: (context, state) {
        final isDeleting = state is DeletedAccountLoading;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('إدارة الحساب', style: AppStyles.text20Bold),
            const SizedBox(height: 16),
            _buildLogoutButton(isDeleting),
            const SizedBox(height: 20),
            _buildDeleteButton(isDeleting),
          ],
        );
      },
    );
  }

  Widget _buildLogoutButton(bool isDeleting) {
    return CustomButton(
      icon: Icons.logout,
      onPressed: isDeleting ? null : () async => await _cubit.userLogout(),
      text: 'تسجيل الخروج',
      color: AppColors.secondaryColor,
      textStyle: AppStyles.text20Bold.copyWith(color: Colors.black),
    );
  }

  Widget _buildDeleteButton(bool isDeleting) {
    return CustomButton(
      icon: Icons.delete,
      onPressed: isDeleting ? null : _confirmDeleteAccount,
      isLoading: isDeleting,
      text: isDeleting ? 'جارٍ الحذف...' : 'حذف الحساب',
      color: AppColors.errorColor,
      textStyle: AppStyles.text16BoldWhite,
    );
  }
}
