// email_and_password_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elbalad_app/core/app/model/service_provider_model.dart';
import 'package:elbalad_app/core/app/model/user_model.dart';
import 'package:elbalad_app/features/auth/domin/repo/auth_repo.dart';
import 'package:elbalad_app/features/auth/presention/cubits/email_password_cubit/email_and_password_state.dart';

class EmailAndPasswordCubit extends Cubit<EmailAndPasswordState> {
  EmailAndPasswordCubit(this._authRepo)
    : super(const EmailAndPasswordInitial());

  final AuthRepo _authRepo;

  Future<void> signUpUser({
    required UserModel user,
    required String email,
    required String password,
  }) async {
    if (state is EmailAndPasswordLoading) return;
    emit(const EmailAndPasswordLoading());

    final result = await _authRepo.createUserAccountWithEmailAndPassword(
      user: user,
      email: email,
      password: password,
    );
    if (isClosed) return;

    result.fold(
      (failure) => emit(EmailAndPasswordFailure(failure)),
      (_) => emit(const EmailAndPasswordSignUpSuccess()),
    );
  }

  Future<void> signUpServiceProvider({
    required ServiceProviderModel provider,
    required String email,
    required String password,
  }) async {
    if (state is EmailAndPasswordLoading) return;
    emit(const EmailAndPasswordLoading());

    final result = await _authRepo
        .createServiceProviderAccountWithEmailAndPassword(
          provider: provider,
          email: email,
          password: password,
        );
    if (isClosed) return;

    result.fold(
      (failure) => emit(EmailAndPasswordFailure(failure)),
      (_) => emit(const EmailAndPasswordSignUpSuccess()),
    );
  }

  Future<void> login({required String email, required String password}) async {
    if (state is EmailAndPasswordLoading) return;
    emit(const EmailAndPasswordLoading());

    final result = await _authRepo.loginWithEmailAndPassword(
      email: email,
      password: password,
    );
    if (isClosed) return;

    result.fold(
      (failure) => emit(EmailAndPasswordFailure(failure)),
      (uid) => emit(EmailAndPasswordLoginSuccess()),
    );
  }
}
