import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:elbalad_app/core/app/model/service_provider_model.dart';
import 'package:elbalad_app/core/app/utils/app_functions.dart';
import 'package:elbalad_app/core/router/app_routes.dart';
import 'package:elbalad_app/features/home/presention/widget/custom_back_button.dart';
import 'package:elbalad_app/features/profile/presention/cubit/profile_cubit.dart';
import 'package:elbalad_app/features/profile/presention/widget/custom_another_user_body_widget.dart';
import 'package:elbalad_app/features/profile/presention/widget/custom_current_user_body_widget.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, this.serviceProvider});
  final ServiceProviderModel? serviceProvider;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool get isCurrentUser => widget.serviceProvider == null;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final cubit = context.read<ProfileCubit>();
      if (isCurrentUser) {
        cubit.getProviderData();
      } else {
        cubit.checkHerafiReview(providerId: widget.serviceProvider!.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text('الملف الشخصي'),
          leading: CustomBackButton(),
          actions: [
            isCurrentUser
                ? IconButton(
                    onPressed: () {
                      context.push(AppRoutes.settings, extra: false);
                    },
                    icon: const Icon(
                      Icons.settings_outlined,
                      color: Colors.white,
                      size: 26,
                    ),
                    tooltip: 'الإعدادات',
                  )
                : Builder(
                    builder: (context) => IconButton(
                      icon: const Icon(Icons.share),
                      onPressed: () => AppFunctions.shareProvider(
                        provider: widget.serviceProvider!,
                      ),
                    ),
                  ),
            SizedBox(width: 6),
          ],
        ),
        body: isCurrentUser
            ? CustomCurrentUserBodyWidget()
            : CustomAnotherUserBodyWidget(
                serviceProvider: widget.serviceProvider!,
              ),
      ),
    );
  }
}
