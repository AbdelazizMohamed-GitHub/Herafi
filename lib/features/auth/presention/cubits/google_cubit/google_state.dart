


import 'package:equatable/equatable.dart';
import 'package:herafi_app/core/app/failure/herafi_failure.dart';

sealed class GoogleState extends Equatable {
  const GoogleState();

  @override
  List<Object?> get props => [];
}

class GoogleInitial extends GoogleState {
  const GoogleInitial();
}

class GoogleLoading extends GoogleState {
  const GoogleLoading();
}

/// بعد إنشاء حساب (عميل أو حرفي) بجوجل
class GoogleSignUpSuccess extends GoogleState {
  const GoogleSignUpSuccess();
}

/// بعد تسجيل الدخول بجوجل
class GoogleLoginSuccess extends GoogleState {
  const GoogleLoginSuccess({required this.uid});

  final String uid;

  @override
  List<Object?> get props => [uid];
}

class GoogleFailure extends GoogleState {
  const GoogleFailure(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}