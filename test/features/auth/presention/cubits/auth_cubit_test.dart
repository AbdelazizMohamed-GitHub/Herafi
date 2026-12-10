import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:herafi_app/core/app/failure/herafi_failure.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/features/auth/data/auth_repo_impl.dart';
import 'package:herafi_app/features/auth/domin/entity/user_entity.dart';
import 'package:herafi_app/features/auth/domin/repo/auth_repo.dart';
import 'package:herafi_app/features/auth/presention/cubits/auth_cubit.dart';
import 'package:herafi_app/features/auth/presention/cubits/auth_state.dart';

void main() {
  const user = UserEntity(
    uid: 'user-1',
    name: 'Test User',
    email: 'user@example.com',
    photoUrl: null,
    createdAt: null,
  );

  test(
    'incomplete Google profile can be completed without signing in again',
    () async {
      final repo = _FakeAuthRepo(user: user);
      final cubit = AuthCubit(authRepo: repo);
      addTearDown(cubit.close);

      await cubit.signInWithGoogle();

      expect(cubit.state, isA<AuthSuccess>());
      expect((cubit.state as AuthSuccess).profileCompleted, isFalse);
      expect(repo.upsertCalls, 1);

      await cubit.createAccount(
        name: user.name,
        role: ServiceProviderRole.user,
        job: '',
        phoneNumber: '',
      );

      expect(cubit.state, isA<AuthSuccess>());
      expect((cubit.state as AuthSuccess).profileCompleted, isTrue);
      expect(repo.signInCalls, 1);
      expect(repo.createAccountCalls, 1);
    },
  );

  test(
    'profile-check failure does not emit success for an incomplete user',
    () async {
      final repo = _FakeAuthRepo(
        user: user,
        profileCheckFailure: const Failure(message: 'Firestore unavailable'),
      );
      final cubit = AuthCubit(authRepo: repo);
      addTearDown(cubit.close);

      await cubit.signInWithGoogle();

      expect(cubit.state, isA<AuthError>());
      expect(repo.upsertCalls, 1);
    },
  );

  test('registration rejects a profile that already exists', () async {
    final repo = _FakeAuthRepo(user: user)..profileCompleted = true;
    final cubit = AuthCubit(authRepo: repo);
    addTearDown(cubit.close);

    await cubit.createAccount(
      name: user.name,
      role: ServiceProviderRole.user,
      job: '',
      phoneNumber: '',
    );

    expect(cubit.state, isA<AuthError>());
    expect(
      (cubit.state as AuthError).failure.message,
      'تم إنشاء الحساب من قبل',
    );
    expect(repo.signInCalls, 1);
    expect(repo.createAccountCalls, 0);
  });

  test('email sign-up emits its own success state', () async {
    final repo = _FakeAuthRepo(user: user);
    final cubit = AuthCubit(authRepo: repo);
    addTearDown(cubit.close);

    await cubit.signUpWithEmail(
      name: user.name,
      email: user.email,
      password: 'password123',
    );

    expect(cubit.state, isA<EmailAuthSuccess>());
    expect((cubit.state as EmailAuthSuccess).user.uid, user.uid);
    expect(repo.emailSignUpCalls, 1);
  });
}

class _FakeAuthRepo implements AuthRepo {
  _FakeAuthRepo({required this.user, this.profileCheckFailure});

  final UserEntity user;
  final Failure? profileCheckFailure;
  bool profileCompleted = false;
  int signInCalls = 0;
  int upsertCalls = 0;
  int createAccountCalls = 0;
  int emailSignUpCalls = 0;

  @override
  Future<Either<Failure, UserEntity>> signInWithGoogle() async {
    signInCalls++;
    return Right(user);
  }

  @override
  Future<Either<Failure, UserEntity>> signUpWithEmailAndPassword({
    required String name,
    required String email,
    required String password,
  }) async {
    emailSignUpCalls++;
    return Right(user);
  }

  @override
  Future<Either<Failure, UserEntity>> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async => Right(user);

  @override
  Future<Either<Failure, void>> upsertGoogleUser({
    required UserEntity user,
  }) async {
    upsertCalls++;
    return const Right(null);
  }

  @override
  Future<Either<Failure, bool>> checkProfileCompleted() async {
    final failure = profileCheckFailure;
    if (failure != null) return Left(failure);
    return Right(profileCompleted);
  }

  @override
  Future<Either<Failure, void>> createAccount({
    required ServiceProviderModel herafi,
  }) async {
    createAccountCalls++;
    profileCompleted = true;
    return const Right(null);
  }

  @override
  Future<Either<Failure, void>> signOut() async => const Right(null);

  @override
  Future<Either<Failure, void>> ensureUserDocument({required UserEntity user}) {
    // TODO: implement ensureUserDocument
    throw UnimplementedError();
  }
}
