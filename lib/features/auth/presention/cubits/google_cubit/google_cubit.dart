// google_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/core/app/model/user_model.dart';
import 'package:herafi_app/features/auth/domin/repo/auth_repo.dart';
import 'package:herafi_app/features/auth/presention/cubits/google_cubit/google_state.dart';


class GoogleCubit extends Cubit<GoogleState> {
  GoogleCubit(this._authRepo) : super(const GoogleInitial());

  final AuthRepo _authRepo;

  Future<void> signUpUser({UserModel? user}) async {
    if (state is GoogleLoading) return;
    emit(const GoogleLoading());

    final result = await _authRepo.createUserAccountWithGoogle(user: user);
    if (isClosed) return;

    result.fold(
      (failure) => emit(GoogleFailure(failure)),
      (_) => emit(const GoogleSignUpSuccess()),
    );
  }

  Future<void> signUpServiceProvider({
    required ServiceProviderModel provider,
  }) async {
    if (state is GoogleLoading) return;
    emit(const GoogleLoading());

    final result = await _authRepo.createServiceProviderAccountWithGoogle(
      provider: provider,
    );
    if (isClosed) return;

    result.fold(
      (failure) => emit(GoogleFailure(failure)),
      (_) => emit(const GoogleSignUpSuccess()),
    );
  }

  Future<void> login() async {
    if (state is GoogleLoading) return;
    emit(const GoogleLoading());

    final result = await _authRepo.loginWithGoogle();
    if (isClosed) return;

    await result.fold(
      (failure) async => emit(GoogleFailure(failure)),
      (data) async {
       
        emit(GoogleLoginSuccess(uid: ''));
      },
    );
  }
}