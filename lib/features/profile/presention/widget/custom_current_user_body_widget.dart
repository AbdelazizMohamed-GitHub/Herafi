import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:herafi_app/core/app/router/hearfi_routes.dart';
import 'package:herafi_app/core/app/utils/l10n_extension.dart';
import 'package:herafi_app/core/app/failure/failure_localization.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';
import 'package:herafi_app/core/widget/custom_error_widget.dart';
import 'package:herafi_app/core/widget/custom_loading_widget.dart';
import 'package:herafi_app/core/widget/custom_snakbar_widget.dart';
import 'package:herafi_app/core/widget/cutom_button.dart';
import 'package:herafi_app/features/profile/presention/cubit/profile_cubit.dart';
import 'package:herafi_app/features/profile/presention/cubit/profile_state.dart';
import 'package:herafi_app/features/profile/presention/widget/custom_herafi_data_widget.dart';
import 'package:herafi_app/features/settings/presention/widget/custom_profile_settings_section.dart';

class CustomCurrentUserBodyWidget extends StatelessWidget {
  const CustomCurrentUserBodyWidget({super.key});

  Future<void> _confirmDeleteAccount(BuildContext context) async {
    final cubit = context.read<ProfileCubit>();

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.l10n.profileDeleteDialogTitle),
        content: Text(context.l10n.profileDeleteConfirmationMessage),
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
    if (confirmed != true || !context.mounted) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const PopScope(
        canPop: false,
        child: Center(child: CustomLoadingWidget()),
      ),
    );

    await cubit.deleteAccount();

    if (context.mounted) Navigator.of(context, rootNavigator: true).pop();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      // الـ UI يتبني بس لحالات تحميل البروفايل، حالات المسح بتتسمع في الـ listener
      buildWhen: (_, state) =>
          state is GetProfileDataLoading ||
          state is ProfileError ||
          state is ProfileLoaded,
      listener: (context, state) {
        if (state is AccountDeleted) {
          context.go(HerafiRoutes.welcome);
        }
        if (state is ProfileError) {
          CustomSnackBarWidget.showToast(
            message: state.failure.localizedMessage(context),
            type: SnackBarType.error,
          );
        }
        if (state is DeleteAccountError) {
          CustomSnackBarWidget.showToast(
            message: state.failure.localizedMessage(context),
            type: SnackBarType.error,
          );
        }
      },
      builder: (context, state) {
        if (state is GetProfileDataLoading) {
          return const Center(child: CustomLoadingWidget());
        }

        if (state is ProfileError) {
          return CustomErrorWidget(
            errorMessage: state.failure.localizedMessage(context),
            onRetry: () => context.read<ProfileCubit>().getHerafiData(),
          );
        }

        if (state is ProfileLoaded) {
          return SingleChildScrollView(
            child: Column(
              children: [
                CustomHerafiDataWidget(serviceProvider: state.herafi),

                const SizedBox(height: 24),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Column(
                    children: [
                      CustomButton(
                        onPressed: () => context.push(
                          HerafiRoutes.editProfile,
                          extra: state.herafi,
                        ),
                        icon: Icons.edit,
                        text: context.l10n.profileEditButton,
                        color: Theme.of(context).colorScheme.primary,
                        textStyle: HerafiStyles.text20White,
                        iconColor: Colors.white,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
