import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:herafi_app/core/app/failure/failure_localization.dart';
import 'package:herafi_app/core/app/router/hearfi_routes.dart';
import 'package:herafi_app/core/app/theme/herafi_colors.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';
import 'package:herafi_app/core/app/utils/l10n_extension.dart';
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
  bool _isDeleting = false;

  Future<void> _confirmDeleteAccount() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.l10n.profileDeleteDialogTitle),
        content: Text(context.l10n.profileDeleteDialogMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(context.l10n.commonCancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(
              context.l10n.commonDelete,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    setState(() => _isDeleting = true);

    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => const PopScope(
        canPop: false,
        child: Center(child: CustomLoadingWidget()),
      ),
    );

    try {
      await context.read<ProfileCubit>().deleteAccount();

      // AccountDeleted / ProfileError بيتعاملوا معاهم الـ BlocListener.
      // ده fallback لو الـ Cubit مطلعش حالة نهائية.
      if (mounted && _isDeleting) {
        Navigator.of(context, rootNavigator: true).pop();
        setState(() => _isDeleting = false);
      }
    } catch (_) {
      if (!mounted) return;

      if (_isDeleting) {
        Navigator.of(context, rootNavigator: true).pop();
        setState(() => _isDeleting = false);
      }

      CustomSnackBarWidget.showToast(
        message: context.l10n.settingsDeleteFailed,
        type: SnackBarType.error,
      );
    }
  }

  void _handleProfileState(BuildContext context, ProfileState state) {
    if (state is AccountDeleted) {
      if (_isDeleting) {
        _isDeleting = false;
        Navigator.of(context, rootNavigator: true).pop();
      }
      context.go(HerafiRoutes.welcome);
      return;
    }

    if (state is ProfileError) {
      if (_isDeleting) {
        _isDeleting = false;
        Navigator.of(context, rootNavigator: true).pop();
      }
      CustomSnackBarWidget.showToast(
        message: state.failure.localizedMessage(context),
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

    return BlocListener<ProfileCubit, ProfileState>(
      listener: _handleProfileState,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            context.l10n.settingsAccountManagement,
            style: HerafiStyles.text20BoldBlack,
          ),
          const SizedBox(height: 16),
          CustomButton(
            icon: Icons.logout,
            onPressed: _isDeleting ? null : _logout,
            text: context.l10n.settingsLogout,
            color: AppColors.goldColor,
            textStyle: HerafiStyles.text20Black.copyWith(color: Colors.black),
          ),
          const SizedBox(height: 20),
          OutlinedButton.icon(
            onPressed: _isDeleting ? null : _confirmDeleteAccount,
            icon: Icon(Icons.delete_forever, color: errorColor),
            label: Text(
              context.l10n.settingsDeleteAccount,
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