import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:herafi_app/core/app/failure/herafi_failure.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/features/auth/domin/entity/user_entity.dart';
import 'package:herafi_app/features/auth/domin/repo/auth_repo.dart';

import 'package:herafi_app/features/auth/presention/cubits/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({
    required this.authRepo,
   
  }) :
       super(AuthInitial());

  final AuthRepo authRepo;
  
  UserEntity? _currentUser;

  void setAuthenticatedUser(UserEntity user) => _currentUser = user;

  Future<void> signUpWithEmail({
    required String name,
    required String email,
    required String password,
  }) async {
    if (_isBusy) return;
    emit(EmailAuthLoading());
    final result = await authRepo.signUpWithEmailAndPassword(
      name: name,
      email: email,
      password: password,
    );
    result.fold((failure) => emit(EmailAuthError(failure: failure)), (user) {
      _currentUser = user;
      emit(EmailAuthSuccess(user: user));
    });
  }

  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) async {
    if (_isBusy) return;
    emit(EmailAuthLoading());
    final result = await authRepo.signInWithEmailAndPassword(email: email, password: password);
    result.fold((failure) => emit(EmailAuthError(failure: failure)), (user) {
      _currentUser = user;
      emit(EmailAuthSuccess(user: user));
    });
  }

  Future<void> signInWithGoogle() async {
    if (_isBusy) return;
    emit(AuthLoading());

    final user = await _signInAndSync();
    if (user == null) return;

    final profile = await authRepo.checkProfileCompleted();
    profile.fold(
      _fail,
      (completed) => emit(AuthSuccess(user: user, profileCompleted: completed)),
    );
  }

  Future<void> createAccount({
    required String name,
    required ServiceProviderRole role,
    required String job,
    required String phoneNumber,
  }) async {
    if (_isBusy) return;

    final user = _currentUser;
    if (user == null) {
      emit(AuthError(failure: const Failure(code: FailureCode.sessionExpired)));
      return;
    }

    emit(AuthLoading());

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

    final result = await authRepo.createAccount(herafi: profile);
    result.fold(
      _fail,
      (_) => emit(AuthSuccess(user: user, profileCompleted: true)),
    );
  }

  Future<void> signOut() async {
    _currentUser = null;
    await authRepo.signOut();
    emit(AuthInitial());
  }

  /// Google sign-in + upsert. يرجع المستخدم أو null بعد ما يبعت الخطأ.
  Future<UserEntity?> _signInAndSync() async {
    final signIn = await authRepo.signInWithGoogle();
    final user = signIn.fold<UserEntity?>((failure) {
      _fail(failure);
      return null;
    }, (user) => user);
    if (user == null) return null;

    final upsert = await authRepo.upsertGoogleUser(user: user);
    final failure = upsert.fold<Failure?>((f) => f, (_) => null);
    if (failure != null) {
      _fail(failure);
      return null;
    }

    _currentUser = user;
    return user;
  }

  void _fail(Failure failure) {
    if (failure is GoogleSignInCancelledFailure) {
      emit(AuthInitial());
    } else {
      emit(AuthError(failure: failure));
    }
  }

  bool get _isBusy => state is AuthLoading || state is EmailAuthLoading;
}
