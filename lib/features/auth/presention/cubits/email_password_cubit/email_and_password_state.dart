import 'package:equatable/equatable.dart';
import 'package:elbalad_app/core/app/failure/app_failure.dart';

sealed class EmailAndPasswordState extends Equatable {
  const EmailAndPasswordState();

  @override
  List<Object?> get props => [];
}

class EmailAndPasswordInitial extends EmailAndPasswordState {
  const EmailAndPasswordInitial();
}

class EmailAndPasswordLoading extends EmailAndPasswordState {
  const EmailAndPasswordLoading();
}

class EmailAndPasswordSignUpSuccess extends EmailAndPasswordState {
  const EmailAndPasswordSignUpSuccess();
}

class EmailAndPasswordLoginSuccess extends EmailAndPasswordState {}

class EmailAndPasswordFailure extends EmailAndPasswordState {
  const EmailAndPasswordFailure(this.failure);

  final AppFailure failure;

  @override
  List<Object?> get props => [failure];
}
