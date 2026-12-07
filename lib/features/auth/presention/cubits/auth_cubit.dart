import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:herafi_app/core/app/failure/herafi_failure.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/features/auth/domin/entity/user_entity.dart';
import 'package:herafi_app/features/auth/domin/repo/auth_repo.dart';
import 'package:herafi_app/features/auth/presention/cubits/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({required this.authRepo}) : super(AuthInitial());

  final AuthRepo authRepo;
  UserEntity? _currentUser;
  bool _isSubmitting = false;

  void setAuthenticatedUser(UserEntity user) {
    _currentUser = user;
  }

  Future<void> signInWithGoogle() async {
    if (_isSubmitting) return;
    _isSubmitting = true;
    emit(AuthLoading());

    try {
      final signInResult = await authRepo.signInWithGoogle();
      await signInResult.fold<Future<void>>(
        (failure) async => emit(AuthError(failure: failure)),
        (user) async {
          _currentUser = user;

          final upsertResult = await authRepo.upsertGoogleUser(user: user);
          final upsertFailure = upsertResult.fold<Failure?>(
            (failure) => failure,
            (_) => null,
          );
          if (upsertFailure != null) {
            emit(AuthError(failure: upsertFailure));
            return;
          }

          final profileResult = await authRepo.checkProfileCompleted();
          final profileFailure = profileResult.fold<Failure?>(
            (failure) => failure,
            (_) => null,
          );
          if (profileFailure != null) {
            emit(AuthError(failure: profileFailure));
            return;
          }

          final profileCompleted = profileResult.fold(
            (_) => false,
            (completed) => completed,
          );
          emit(
            AuthSuccess(
              user: user,
              profileCompleted: profileCompleted,
            ),
          );
        },
      );
    } on Exception catch (error) {
      emit(
        AuthError(
          failure: Failure(message: 'تعذر تسجيل الدخول: $error'),
        ),
      );
    } finally {
      _isSubmitting = false;
    }
  }

  Future<void> createAccount({
    required String name,
    required ServiceProviderRole role,
    required String job,
    required String phoneNumber,
  }) async {
    if (_isSubmitting) return;
    _isSubmitting = true;
    emit(AuthLoading());

    try {
      UserEntity? authenticatedUser = _currentUser;
      if (authenticatedUser == null) {
        final signInResult = await authRepo.signInWithGoogle();
        final signInFailure = signInResult.fold<Failure?>(
          (failure) => failure,
          (_) => null,
        );
        if (signInFailure != null) {
          emit(AuthError(failure: signInFailure));
          return;
        }

        authenticatedUser = signInResult.fold(
          (_) => null,
          (signedInUser) => signedInUser,
        );
        if (authenticatedUser == null) {
          emit(
            AuthError(
              failure: const Failure(
                message: 'تعذر الحصول على بيانات حساب Google',
              ),
            ),
          );
          return;
        }
        _currentUser = authenticatedUser;

        final upsertResult = await authRepo.upsertGoogleUser(
          user: authenticatedUser,
        );
        final upsertFailure = upsertResult.fold<Failure?>(
          (failure) => failure,
          (_) => null,
        );
        if (upsertFailure != null) {
          emit(AuthError(failure: upsertFailure));
          return;
        }
      }

      final user = authenticatedUser;
      if (user == null) {
        emit(
          AuthError(
            failure: const Failure(
              message: 'يجب تسجيل الدخول باستخدام Google أولًا',
            ),
          ),
        );
        return;
      }

      final profileResult = await authRepo.checkProfileCompleted();
      final profileFailure = profileResult.fold<Failure?>(
        (failure) => failure,
        (_) => null,
      );
      if (profileFailure != null) {
        emit(AuthError(failure: profileFailure));
        return;
      }

      final profileCompleted = profileResult.fold(
        (_) => false,
        (completed) => completed,
      );
      if (profileCompleted) {
        emit(
          AuthError(
            failure: const Failure(message: 'تم إنشاء الحساب من قبل'),
          ),
        );
        return;
      }

      final profile = ServiceProviderModel(
        id: user.uid,
        name: name.trim(),
        role: role,
        jobTitle: role == ServiceProviderRole.user ? [] : [job],
        location: '',
        phoneNumber: phoneNumber.trim(),
        imageUrl: user.photoUrl,
        createdAt: user.createdAt ?? DateTime.now(),
      );

      final createResult = await authRepo.createAccount(herafi: profile);
      createResult.fold(
        (failure) => emit(AuthError(failure: failure)),
        (_) => emit(AuthSuccess(user: user, profileCompleted: true)),
      );
    } on Exception catch (error) {
      emit(
        AuthError(
          failure: Failure(message: 'حدث خطأ أثناء إنشاء الحساب: $error'),
        ),
      );
    } finally {
      _isSubmitting = false;
    }
  }
}
