import 'package:elBalad_app/core/app/failure/app_failure.dart';

class AccountSettingState {}

class AccountSettingInitail extends AccountSettingState {}

class AccountDeleteRequiresReauth extends AccountSettingState {
  final bool isGoogle;
  AccountDeleteRequiresReauth({required this.isGoogle});
}

class DeletedAccountLoading extends AccountSettingState {}

class AccountDeleted extends AccountSettingState {}

class AccountLoggedOut extends AccountSettingState {}

class AccountSettingFailure extends AccountSettingState {
  final AppFailure failure;

  AccountSettingFailure({required this.failure});
}
