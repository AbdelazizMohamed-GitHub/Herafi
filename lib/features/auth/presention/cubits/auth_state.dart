import 'package:herafi_app/core/app/failure/herafi_failure.dart';
import 'package:herafi_app/features/auth/domin/entity/user_entity.dart';

abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {
  AuthSuccess({required this.user, this.profileCompleted = false});

  final UserEntity user;
  final bool profileCompleted;
}

class AuthError extends AuthState {
  AuthError({required this.failure});

  final Failure failure;
}
