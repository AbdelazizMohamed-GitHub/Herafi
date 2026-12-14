import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:herafi_app/core/app/failure/failure_messages.dart';
import 'package:herafi_app/core/app/router/hearfi_routes.dart';
import 'package:herafi_app/core/app/theme/app_colors.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';
import 'package:herafi_app/core/widget/custom_loading_widget.dart';
import 'package:herafi_app/core/widget/custom_snakbar_widget.dart';
import 'package:herafi_app/core/widget/cutom_button.dart';
import 'package:herafi_app/features/profile/presention/cubit/profile_cubit.dart';
import 'package:herafi_app/features/profile/presention/cubit/profile_state.dart';

class CustomAccountManagementWidget extends StatefulWidget {
  const CustomAccountManagementWidget({super.key});

  @override
  State<CustomAccountManagementWidget> createState() =>
      _CustomAccountManagementWidgetState();
}

class _CustomAccountManagementWidgetState
    extends State<CustomAccountManagementWidget> {
  bool _isLoadingDialogShown = false;

  Future<void> _confirmDeleteAccount() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('حذف الحساب'),
        content: Text(
          'سيتم حذف حسابك وبياناتك نهائياً، ولن تتمكن من استعادتها. هل أنت متأكد؟',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text('إلغاء'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(
              'حذف',
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;
    context.read<ProfileCubit>().deleteAccount();
  }

  void _showLoadingDialog() {
    if (_isLoadingDialogShown) return;
    _isLoadingDialogShown = true;
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      useRootNavigator: true,
      builder: (_) => const PopScope(
        canPop: false,
        child: Center(child: CustomLoadingWidget()),
      ),
    );
  }

  void _hideLoadingDialog() {
    if (!_isLoadingDialogShown) return;
    _isLoadingDialogShown = false;
    Navigator.of(context, rootNavigator: true).pop();
  }

  void _handleProfileState(BuildContext context, ProfileState state) {
    if (state is AccountDeletLoading) {
      _showLoadingDialog();
    } else if (state is AccountDeleted) {
      _hideLoadingDialog();
      context.go(HerafiRoutes.welcome);
    } else if (state is ProfileError) {
      _hideLoadingDialog();
      CustomSnackBarWidget.showToast(
        message: state.failure.message.toString(),
        type: SnackBarType.error,
      );
    }
  }

  Future<void> _logout() async {
    await context.read<ProfileCubit>().userLogout();
    if (!mounted) return;
    context.go(HerafiRoutes.welcome);
  }

  @override
  Widget build(BuildContext context) {
    final errorColor = Theme.of(context).colorScheme.error;
    final isDeleting = context.select<ProfileCubit, bool>(
      (c) => c.state is AccountDeletLoading,
    );

    return BlocListener<ProfileCubit, ProfileState>(
      listenWhen: (prev, curr) =>
          curr is AccountDeletLoading ||
          curr is AccountDeleted ||
          curr is ProfileError,
      listener: _handleProfileState,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('إدارة الحساب', style: HerafiStyles.text20Bold),
          const SizedBox(height: 16),
          CustomButton(
            icon: Icons.logout,
            onPressed: isDeleting ? null : _logout,
            text: 'تسجيل الخروج',
            color: AppColors.goldColor,
            textStyle: HerafiStyles.text20Bold.copyWith(color: Colors.black),
          ),
          const SizedBox(height: 20),
          OutlinedButton.icon(
            onPressed: isDeleting ? null : _confirmDeleteAccount,
            icon: Icon(Icons.delete_forever, color: errorColor),
            label: Text(
              'حذف الحساب',
              style: TextStyle(
                color: errorColor,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: errorColor),
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
        ],
      ),
    );
  }
}
