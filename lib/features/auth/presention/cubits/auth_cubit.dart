import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/features/auth/domin/repo/auth_repo.dart';
import 'package:herafi_app/features/auth/presention/cubits/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({required this.authRepo}) : super(AuthInitial());

  final AuthRepo authRepo;

  Future<void> signInWithGoogle() async {
    emit(AuthLoading());
    final result = await authRepo.signInWithGoogle();
    result.fold(
      (failure) => emit(AuthError(failure: failure)),
      (user) => emit(AuthSuccess(user: user)),
    );
  }

  Future<void> createAccount({
    required String name,
    required ServiceProviderRole role,
    required String job,
    required String phoneNumber,
  }) async {
    emit(AuthLoading());
    final signInResult = await authRepo.signInWithGoogle();
    await signInResult.fold<Future<void>>(
      (failure) async => emit(AuthError(failure: failure)),
      (user) async {
        final profile = ServiceProviderModel(
          id: user.uid,
          name: name,
          role: role,
          jobTitle: role != ServiceProviderRole.user ? [job] : [],
          location: '',
          phoneNumber: phoneNumber,
          imageUrl: user.photoUrl,
          createdAt: user.createdAt ?? DateTime.now(),
        );

        final result = await authRepo.createAccount(herafi: profile);
        result.fold(
          (failure) => emit(AuthError(failure: failure)),
          (_) => emit(AuthSuccess(user: user, profileCompleted: true)),
        );
      },
    );
  }
}
