import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:herafi_app/core/app/di/service_locator.dart';
import 'package:herafi_app/core/app/router/hearfi_routes.dart';
import 'package:herafi_app/core/widget/custom_error_widget.dart';
import 'package:herafi_app/features/auth/domin/repo/auth_repo.dart';

class CheckAuthScreen extends StatefulWidget {
  const CheckAuthScreen({super.key});

  @override
  State<CheckAuthScreen> createState() => _CheckAuthScreenState();
}

class _CheckAuthScreenState extends State<CheckAuthScreen> {
  late final StreamSubscription<User?> _authSubscription;
  User? _currentUser;
  String? _errorMessage;
  int _checkId = 0;

  @override
  void initState() {
    super.initState();
    _authSubscription = FirebaseAuth.instance.authStateChanges().listen(
      (user) {
        _currentUser = user;
        unawaited(_handleAuthChange(user));
      },
      onError: (Object error, StackTrace stackTrace) {
        if (mounted) {
          setState(() => _errorMessage = 'تعذر التحقق من حالة تسجيل الدخول');
        }
      },
    );
  }

  Future<void> _handleAuthChange(User? user) async {
    final checkId = ++_checkId;
    if (mounted) {
      setState(() => _errorMessage = null);
    }

    if (user == null) {
      if (mounted) context.go(HerafiRoutes.welcome);
      return;
    }

    try {
      final hasProfile = await getIt<AuthRepo>().checkUserExists();
      if (!mounted || checkId != _checkId) return;

      context.go(hasProfile ? HerafiRoutes.home : HerafiRoutes.welcome);
    } on Exception {
      if (!mounted || checkId != _checkId) return;
      setState(() => _errorMessage = 'حدث خطأ، تأكد من الاتصال بالإنترنت');
    }
  }

  @override
  void dispose() {
    _authSubscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _errorMessage != null
          ? CustomErrorWidget(
              errorMessage: _errorMessage!,
              onRetry: () => _handleAuthChange(_currentUser),
            )
          : const Center(child: CircularProgressIndicator()),
    );
  }
}
