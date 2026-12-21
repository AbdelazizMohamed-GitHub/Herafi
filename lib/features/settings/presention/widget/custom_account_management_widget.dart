import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:herafi_app/core/router/app_routes.dart';
import 'package:herafi_app/core/app/theme/app_colors.dart';
import 'package:herafi_app/core/app/theme/app_style.dart';
import 'package:herafi_app/core/widget/custom_snakbar_widget.dart';
import 'package:herafi_app/core/widget/cutom_button.dart';
import 'package:herafi_app/features/profile/presention/cubit/profile_cubit.dart';
import 'package:herafi_app/features/profile/presention/cubit/profile_state.dart';
import 'package:herafi_app/features/settings/presention/cubit/accoun_setting_cubit.dart';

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
              style: TextStyle(
                color: Theme.of(dialogContext).colorScheme.error,
              ),
            ),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;
    context.read<AccountSettingCubit>().deleteAccount();
  }

  Future<void> _askPassword() async {
    final cubit = context.read<AccountSettingCubit>();
    final controller = TextEditingController();

    final password = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('تأكيد الهوية'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('لحذف الحساب أدخل كلمة المرور الحالية.'),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              obscureText: true,
              autofocus: true,
              decoration: const InputDecoration(hintText: 'كلمة المرور'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, controller.text),
            child: const Text('تأكيد'),
          ),
        ],
      ),
    );
    controller.dispose();

    if (password != null && password.isNotEmpty) {
      cubit.reauthWithPasswordAndDelete(password);
    }
  }

  Future<void> _confirmGoogleReauth() async {
    final cubit = context.read<AccountSettingCubit>();

    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('تأكيد الهوية'),
        content: const Text('لحذف الحساب نحتاج تسجيل الدخول بجوجل مرة أخرى.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('متابعة'),
          ),
        ],
      ),
    );

    if (ok == true) cubit.reauthWithGoogleAndDelete();
  }

  Future<void> _logout() async {
    await context.read<AccountSettingCubit>().userLogout();
    if (!mounted) return;
    context.go(AppRoutes.welcome);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      listenWhen: (prev, curr) =>
          curr is AccountDeleted ||
          curr is ProfileError ||
          curr is AccountDeleteRequiresReauth,
      listener: (context, state) {
        if (state is AccountDeleted) {
          context.go(AppRoutes.welcome);
        } else if (state is ProfileError) {
          CustomSnackBarWidget.showToast(message: state.failure.message);
        } else if (state is AccountDeleteRequiresReauth) {
          state.isGoogle ? _confirmGoogleReauth() : _askPassword();
        }
      },
      buildWhen: (prev, curr) =>
          curr is AccountDeletLoading ||
          curr is AccountDeleted ||
          curr is ProfileError ||
          curr is AccountDeleteRequiresReauth,
      builder: (context, state) {
        final isDeleting = state is AccountDeletLoading;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('إدارة الحساب', style: AppStyles.text20Bold),
            const SizedBox(height: 16),
            CustomButton(
              icon: Icons.logout,
              onPressed: isDeleting ? null : _logout,
              text: 'تسجيل الخروج',
              color: AppColors.goldColor,
              textStyle: AppStyles.text20Bold.copyWith(color: Colors.black),
            ),
            const SizedBox(height: 20),
            CustomButton(
              onPressed: isDeleting ? null : _confirmDeleteAccount,
              isLoading: isDeleting,
              text: isDeleting ? 'جارٍ الحذف...' : 'حذف الحساب',
              color: AppColors.darkError,
              textStyle: AppStyles.text16BoldWhite,
              icon: Icons.delete,
            ),
          ],
        );
      },
    );
  }
}
