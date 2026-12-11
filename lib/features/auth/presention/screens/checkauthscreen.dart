import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:herafi_app/core/services/service_locator.dart';
import 'package:herafi_app/core/app/failure/failure_localization.dart';
import 'package:herafi_app/core/app/failure/herafi_failure.dart';
import 'package:herafi_app/core/app/router/hearfi_routes.dart';
import 'package:herafi_app/core/widget/custom_error_widget.dart';
import 'package:herafi_app/features/auth/domin/entity/user_entity.dart';
import 'package:herafi_app/features/auth/domin/repo/auth_repo.dart';

class CheckAuthScreen extends StatefulWidget {
  const CheckAuthScreen({super.key});

  @override
  State<CheckAuthScreen> createState() => _CheckAuthScreenState();
}

class _CheckAuthScreenState extends State<CheckAuthScreen> {
  late final StreamSubscription<User?> _authSubscription;
  User? _currentUser;
  Failure? _failure;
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
          setState(() => _failure = const Failure());
        }
      },
    );
  }

  Future<void> _handleAuthChange(User? user) async {
    final checkId = ++_checkId;
    if (mounted) {
      setState(() => _failure = null);
    }

    if (user == null) {
      if (mounted) context.go(HerafiRoutes.welcome);
      return;
    }

    final authRepo = getIt<AuthRepo>();
    final userEntity = UserEntity(
      uid: user.uid,
      name: user.displayName ?? '',
      email: user.email ?? '',
      photoUrl: user.photoURL,
      createdAt: user.metadata.creationTime,
    );

    try {
      // Creates the user document only if it doesn't exist yet.
      // Must never overwrite role / job / phoneNumber of an existing user.
      final ensureResult = await authRepo.ensureUserDocument(user: userEntity);
      final ensureFailure = ensureResult.fold((failure) => failure, (_) => null);
      if (ensureFailure != null) {
        if (!mounted || checkId != _checkId) return;
        setState(() => _failure = ensureFailure);
        return;
      }

      final profileResult = await authRepo.checkProfileCompleted();
      if (!mounted || checkId != _checkId) return;

      profileResult.fold(
        (failure) => setState(() => _failure = failure),
        (profileCompleted) => context.go(
          profileCompleted ? HerafiRoutes.home : HerafiRoutes.signUp,
          extra: profileCompleted ? null : userEntity,
        ),
      );
    } catch (_) {
      if (!mounted || checkId != _checkId) return;
      setState(() => _failure = const Failure(code: FailureCode.network));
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
      body: _failure != null
          ? CustomErrorWidget(
              errorMessage: _failure!.localizedMessage(context),
              onRetry: () => _handleAuthChange(_currentUser),
            )
          : const Center(child: CircularProgressIndicator()),
    );
  }
}