import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:herafi_app/core/app/router/hearfi_routes.dart';
import 'package:herafi_app/core/app/theme/herafi_colors.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';
import 'package:herafi_app/core/widget/custom_snakbar_widget.dart';
import 'package:herafi_app/features/profile/presention/cubit/profile_cubit.dart';
import 'package:herafi_app/features/profile/presention/cubit/profile_state.dart';

class AddReviewBottomSheet extends StatefulWidget {
  const AddReviewBottomSheet({super.key, required this.herafiId});

  final String herafiId;

  @override
  State<AddReviewBottomSheet> createState() => _AddReviewBottomSheetState();
}

class _AddReviewBottomSheetState extends State<AddReviewBottomSheet> {
  final _commentController = TextEditingController();
  int _rating = 0;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

 Future<void> _submitReview() async {
  if (_rating == 0) {
    CustomSnackBarWidget.show(
      context,
      message: 'اختر عدد النجوم أولًا',
      type: SnackBarType.warning,
    );
    return;
  }

  final user = FirebaseAuth.instance.currentUser;

  if (user == null) {
    context.go(HerafiRoutes.signIn);
    return;
  }

  await context.read<ProfileCubit>().addReview(
    herafiId: widget.herafiId,
    userId: user.uid,
    userName: user.displayName?.trim().isNotEmpty == true
        ? user.displayName!.trim()
        : 'مستخدم',
    rating: _rating,
    comment: _commentController.text.trim(),
  );
}

  @override
 
@override
Widget build(BuildContext context) {
  final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

  return BlocConsumer<ProfileCubit, ProfileState>(
    listenWhen: (previous, current) =>
        current is AddReviewSuccess ||
        current is ProfileError,

    listener: (context, state) {
      if (state is AddReviewSuccess) {
        Navigator.of(context).pop();

        // رسالة النجاح يمكن عرضها من الصفحة الأم
      }

      if (state is ProfileError) {
        CustomSnackBarWidget.show(
          context,
          message: state.failure.message,
          type: SnackBarType.error,
        );
      }
    },

    builder: (context, state) {
      final isLoading = state is AddReviewLoading;

      return SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            24,
            24,
            24,
            bottomInset + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'أضف تقييمك',
                style: HerafiStyles.text20Black,
              ),

              const SizedBox(height: 16),

              const Text('اختر عدد النجوم'),

              const SizedBox(height: 8),

              Directionality(
                textDirection: TextDirection.ltr,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) {
                    final value = index + 1;

                    return IconButton(
                      onPressed: isLoading
                          ? null
                          : () => setState(() => _rating = value),
                      icon: Icon(
                        value <= _rating
                            ? Icons.star
                            : Icons.star_border,
                        color: HerafiColors.goldColor,
                        size: 36,
                      ),
                    );
                  }),
                ),
              ),

              const SizedBox(height: 8),

              TextField(
                controller: _commentController,
                enabled: !isLoading,
                maxLines: 3,
                textDirection: TextDirection.rtl,
                decoration: const InputDecoration(
                  labelText: 'تعليقك (اختياري)',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 16),

              SizedBox(
                height: 48,
                child: ElevatedButton(
                  onPressed: isLoading ? null : _submitReview,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: HerafiColors.goldColor,
                    foregroundColor: Colors.white,
                  ),
                  child: isLoading
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text('إرسال التقييم'),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

}
