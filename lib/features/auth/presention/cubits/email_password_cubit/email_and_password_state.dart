
import 'package:equatable/equatable.dart';
import 'package:herafi_app/core/app/failure/herafi_failure.dart';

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

class EmailAndPasswordLoginSuccess extends EmailAndPasswordState {

}

class EmailAndPasswordFailure extends EmailAndPasswordState {
  const EmailAndPasswordFailure(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}