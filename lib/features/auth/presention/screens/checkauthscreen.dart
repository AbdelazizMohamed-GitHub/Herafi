import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:herafi_app/core/app/di/service_locator.dart';
import 'package:herafi_app/core/app/router/hearfi_routes.dart';
import 'package:herafi_app/core/widget/custom_error_widget.dart';
import 'package:herafi_app/features/auth/domin/auth_repo.dart';

class CheckAuthScreen extends StatefulWidget {
  const CheckAuthScreen({super.key});

  @override
  State<CheckAuthScreen> createState() => _CheckAuthScreenState();
}

class _CheckAuthScreenState extends State<CheckAuthScreen> {
  String? errorMessage;

  @override
  void initState() {
  super.initState();

  WidgetsBinding.instance.addPostFrameCallback((_) {
    _checkAuth();
  });
}
  Future<void> _checkAuth() async {
    setState(() => errorMessage = null);

    try {
      final user = FirebaseAuth.instance.currentUser;

      // مش مسجل دخول
      if (user == null) {
        if (!mounted) return;
        context.go(HerafiRoutes.welcome);
        return;
      }

      final hasProfile = await getIt<AuthRepo>().checkUserExists();
      if (!mounted) return;

      if (hasProfile) {
        context.go(HerafiRoutes.home);
      } else {
        // عمل verify بس مكمّلش إنشاء الحساب
        context.go(HerafiRoutes.welcome);
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => errorMessage = 'حدث خطأ، تأكد من الاتصال بالإنترنت');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: errorMessage != null
          ? CustomErrorWidget(
              errorMessage: errorMessage!,
              onRetry: _checkAuth,
            )
          : const Center(child: CircularProgressIndicator()),
    );
  }
}