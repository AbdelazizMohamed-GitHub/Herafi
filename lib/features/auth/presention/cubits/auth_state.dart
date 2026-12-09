import 'package:equatable/equatable.dart';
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

abstract class EmailAuthState extends AuthState {}

class EmailAuthLoading extends EmailAuthState with Equatable {
  @override
  List<Object?> get props => const [];
}

class EmailAuthSuccess extends EmailAuthState with Equatable {
  EmailAuthSuccess({required this.user});

  final UserEntity user;

  @override
  List<Object?> get props => [user.uid];
}

class EmailAuthError extends EmailAuthState with Equatable {
  EmailAuthError({required this.failure});

  final Failure failure;

  @override
  List<Object?> get props => [failure.code, failure.message];
}
