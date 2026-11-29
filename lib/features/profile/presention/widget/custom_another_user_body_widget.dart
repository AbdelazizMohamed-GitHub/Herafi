import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:herafi_app/core/app/funcation/funcation.dart';
import 'package:herafi_app/core/app/model/herafi_model.dart';
import 'package:herafi_app/core/app/theme/herafi_colors.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';
import 'package:herafi_app/core/widget/custom_snakbar_widget.dart';
import 'package:herafi_app/core/widget/cutom_button.dart';
import 'package:herafi_app/features/profile/presention/cubit/profile_cubit.dart';
import 'package:herafi_app/features/profile/presention/cubit/profile_state.dart';
import 'package:herafi_app/features/profile/presention/widget/custom_herafi_data_widget.dart';

class CustomAnotherUserBodyWidget extends StatefulWidget {
  const CustomAnotherUserBodyWidget({super.key, required this.herafi});
  final HerafiModel herafi;

  @override
  State<CustomAnotherUserBodyWidget> createState() =>
      _CustomAnotherUserBodyWidgetState();
}

class _CustomAnotherUserBodyWidgetState
    extends State<CustomAnotherUserBodyWidget> {
  late HerafiModel currentHerafi;

  @override
  void initState() {
    super.initState();
    currentHerafi = widget.herafi;
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state is CheckUserReviewedLoaded &&
            state.herafi != null &&
            state.herafiId == widget.herafi.id) {
          // setState عشان الشاشة تتعمل rebuild ببيانات الحرفي الجديدة
          setState(() => currentHerafi = state.herafi!);
        } else if (state is ProfileError) {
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
            CustomHerafiDataWidget(herafi: currentHerafi),
            BlocSelector<ProfileCubit, ProfileState, bool?>(
              selector: (state) =>
                  state is CheckUserReviewedLoaded &&
                      state.herafiId == widget.herafi.id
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
                      iconColor: Colors.white,
                      color: HerafiColors.darkBlueColor,
                      textStyle: HerafiStyles.text16BoldWhite,
                      icon: Icons.check_circle_outline,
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
                    onPressed: () => HerafiFunctions.openReviewSheet(
                      context,
                      currentHerafi.id,
                    ),
                    text: 'أضف تقييم',
                    color: HerafiColors.goldColor,
                    textStyle: HerafiStyles.text20Black,
                    icon: Icons.edit_outlined,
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