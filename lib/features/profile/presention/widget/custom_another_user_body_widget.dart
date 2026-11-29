import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:herafi_app/app/model/herafi_model.dart';
import 'package:herafi_app/app/router/hearfi_routes.dart';
import 'package:herafi_app/app/theme/herafi_colors.dart';
import 'package:herafi_app/app/theme/herafi_style.dart';
import 'package:herafi_app/core/widget/custom_snakbar_widget.dart';
import 'package:herafi_app/core/widget/cutom_button.dart';
import 'package:herafi_app/features/profile/presention/cubit/profile_cubit.dart';
import 'package:herafi_app/features/profile/presention/cubit/profile_state.dart';
import 'package:herafi_app/features/profile/presention/widget/add_review_bottom_sheet.dart';
import 'package:herafi_app/features/profile/presention/widget/custom_herafi_data_widget.dart';

class CustomAnotherUserBodyWidget extends StatelessWidget {
  const CustomAnotherUserBodyWidget({super.key, required this.herafi});

  final HerafiModel herafi;

  void _openReviewSheet(BuildContext context) {
    final currentUser = FirebaseAuth.instance.currentUser;

    if (currentUser == null) {
      CustomSnackBarWidget.show(
        context,
        message: 'سجّل الدخول لإضافة تقييم',
        type: SnackBarType.warning,
        onTap: () => context.push(HerafiRoutes.signIn),
        textButton: 'تسجيل الدخول',
      );
      return;
    }

    if (currentUser.uid == herafi.id) {
      CustomSnackBarWidget.show(
        context,
        message: 'لا يمكنك تقييم ملفك الشخصي',
        type: SnackBarType.warning,
      );
      return;
    }

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => AddReviewBottomSheet(herafiId: herafi.id),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state is ProfileError) {
          CustomSnackBarWidget.show(
            context,
            message: state.failure.message,
            type: SnackBarType.warning,
          );
        }
      },
      child: SingleChildScrollView(
        child: Column(
          children: [
            CustomHerafiDataWidget(herafi: herafi),
            BlocSelector<ProfileCubit, ProfileState, bool?>(
              selector: (state) =>
                  state is CheckUserReviewedLoaded && state.herafiId == herafi.id
                  ? state.isReviwed
                  : null,
              builder: (context, hasReviewed) {
                // 1) لسه بنتحقق من السيرفر: لودينج
                if (hasReviewed == null) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: CircularProgressIndicator(),
                  );
                }

                // 2) قيّم قبل كده: زرار معطّل
                if (hasReviewed) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 16,
                    ),
                    child: CustomButton(
                      onPressed: null,
                      text: 'تم التقييم',
                      color: HerafiColors.darkBlueColor,
                      textStyle: HerafiStyles.text16WhiteBold,
                    ),
                  );
                }

                // 3) ما قيّمش: زرار التقييم
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 16,
                  ),
                  child: CustomButton(
                    onPressed: () => _openReviewSheet(context),
                    text: 'أضف تقييم',
                    color: HerafiColors.goldColor,
                    textStyle: HerafiStyles.text20Black,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}