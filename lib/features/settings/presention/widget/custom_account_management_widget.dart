import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:herafi_app/core/app/router/hearfi_routes.dart';
import 'package:herafi_app/core/app/theme/app_colors.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';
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
  Future<void> _confirmDeleteAccount() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('حذف الحساب'),
        content: const Text(
          'سيتم حذف حسابك وبياناتك نهائياً، ولن تتمكن من استعادتها. هل أنت متأكد؟',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('إلغاء'),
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

  Future<void> _logout() async {
    await context.read<ProfileCubit>().userLogout();
    if (!mounted) return;
    context.go(HerafiRoutes.welcome);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      listenWhen: (prev, curr) =>
          curr is AccountDeleted ||
          curr is ProfileError ||
          curr is DeleteAccountError,
      listener: (context, state) {
        if (state is AccountDeleted) {
          context.go(HerafiRoutes.welcome);
        } else if (state is ProfileError) {
          CustomSnackBarWidget.showToast(message: state.failure.message);
        } else if (state is DeleteAccountError) {
          CustomSnackBarWidget.showToast(message: state.failure.message);
        }
      },
      buildWhen: (prev, curr) =>
          curr is AccountDeletLoading ||
          prev is AccountDeletLoading ||
          curr is AccountDeleted ||
          curr is DeleteAccountError ||
          curr is ProfileError,
      builder: (context, state) {
        final isDeleting = state is AccountDeletLoading;

        return Column(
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
            CustomButton(
              onPressed: _confirmDeleteAccount,
              isLoading: isDeleting,
              text: isDeleting ? 'جارٍ الحذف...' : 'حذف الحساب',
              color: AppColors.darkError,
              textStyle: HerafiStyles.text16BoldWhite,
              icon: Icons.delete,
            ),
          ],
        );
      },
    );
  }
}
