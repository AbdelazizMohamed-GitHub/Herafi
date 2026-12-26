import 'package:dartz/dartz.dart';
import 'package:elbalad_app/core/app/constant/data/app_list.dart';
import 'package:elbalad_app/core/app/failure/app_failure.dart';
import 'package:elbalad_app/core/app/model/service_provider_model.dart';
import 'package:elbalad_app/core/app/model/user_model.dart';
import 'package:elbalad_app/core/app/utils/app_validate.dart';
import 'package:elbalad_app/features/auth/domin/repo/auth_repo.dart';
import 'package:elbalad_app/features/auth/presention/cubits/email_password_cubit/email_and_password_cubit.dart';
import 'package:elbalad_app/features/auth/presention/cubits/email_password_cubit/email_and_password_state.dart';
import 'package:elbalad_app/features/auth/presention/cubits/google_cubit/google_cubit.dart';
import 'package:elbalad_app/features/auth/presention/cubits/google_cubit/google_state.dart';
import 'package:elbalad_app/features/home/domin/repo/home_repo.dart';
import 'package:elbalad_app/features/home/presention/cubits/home_cubit/home_cubit.dart';
import 'package:elbalad_app/features/home/presention/cubits/home_cubit/home_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthRepo extends Mock implements AuthRepo {}

class MockHomeRepo extends Mock implements HomeRepo {}

const failure = AppFailure(message: 'فشل');

void main() {
  group('basics and GoogleCubit', () {
    late MockAuthRepo repo;

    setUp(() => repo = MockAuthRepo());

    test('phone accepts Egyptian numbers with or without +20', () {
      expect(AppValidate.phone('01012345678'), isNull);
      expect(AppValidate.phone('+20 101 234 5678'), isNull);
      expect(AppValidate.phone('01312345678'), isNotNull);
    });

    test('password needs at least 8 characters', () {
      expect(AppValidate.password('1234567'), isNotNull);
      expect(AppValidate.password('12345678'), isNull);
    });

    test('UserModel.fromMap reads legacy keys', () {
      final user = UserModel.fromMap({
        'uid': '1',
        'phoneNumber': '01012345678',
        'role': 'AccountType.provider',
      });

      expect(user.id, '1');
      expect(user.phone, '01012345678');
      expect(user.role, AccountType.provider);
    });

    test('login emits Loading then LoginSuccess', () async {
      when(
        () => repo.loginWithGoogle(),
      ).thenAnswer((_) async => const Right(null));
      final cubit = GoogleCubit(repo);

      final expectation = expectLater(
        cubit.stream,
        emitsInOrder(const [GoogleLoading(), GoogleLoginSuccess(uid: '')]),
      );
      await cubit.login();

      await expectation;
      await cubit.close();
    });

    test('login emits Loading then Failure', () async {
      when(
        () => repo.loginWithGoogle(),
      ).thenAnswer((_) async => const Left(failure));
      final cubit = GoogleCubit(repo);

      final expectation = expectLater(
        cubit.stream,
        emitsInOrder(const [GoogleLoading(), GoogleFailure(failure)]),
      );
      await cubit.login();

      await expectation;
      await cubit.close();
    });
  });

  group('AppValidate', () {
    test('name', () {
      expect(AppValidate.name('  '), isNotNull);
      expect(AppValidate.name('ab'), isNotNull);
      expect(AppValidate.name('علي'), isNull);
    });

    test('email', () {
      expect(AppValidate.email(null), isNotNull);
      expect(AppValidate.email('ahmed.com'), isNotNull);
      expect(AppValidate.email(' a@test.com '), isNull);
    });

    test('confirmPassword', () {
      expect(AppValidate.confirmPassword('', '12345678'), isNotNull);
      expect(AppValidate.confirmPassword('1234', '12345678'), isNotNull);
      expect(AppValidate.confirmPassword('12345678', '12345678'), isNull);
    });

    test('location and job', () {
      expect(AppValidate.location('ab'), isNotNull);
      expect(AppValidate.location('بنها'), isNull);
      expect(AppValidate.job('  '), isNotNull);
      expect(AppValidate.job('سباك'), isNull);
    });
  });

  group('AppFailure', () {
    test('network error sets isNoInternet', () {
      expect(
        AppFailure.fromCode('network-request-failed').isNoInternet,
        isTrue,
      );
    });

    test('cancel codes return GoogleSignInCancelledFailure', () {
      expect(
        AppFailure.fromCode('cancelled'),
        isA<GoogleSignInCancelledFailure>(),
      );
    });

    test('unknown code returns default message', () {
      expect(AppFailure.fromCode('xyz').message, 'حصلت مشكلة، حاول تاني');
    });
  });

  group('models', () {
    test('parseAccountType', () {
      expect(parseAccountType('client'), AccountType.client);
      expect(parseAccountType('admin'), isNull);
      expect(parseAccountType(5), isNull);
    });

    test('UserModel.copyWith keeps other fields', () {
      const user = UserModel(id: '1', name: 'Ali', phone: '010');
      final copy = user.copyWith(name: 'Omar');
      expect(copy.name, 'Omar');
      expect(copy.phone, '010');
    });

    test('provider uses defaults for empty map', () {
      final p = ServiceProviderModel.fromMap({});
      expect(p.sector, Sector.elBald);
      expect(p.role, AccountType.provider);
      expect(p.jobTitle, isEmpty);
      expect(p.rating, 0);
    });

    test('provider converts String jobTitle and int rating', () {
      final p = ServiceProviderModel.fromMap({'jobTitle': 'سباك', 'rating': 4});
      expect(p.jobTitle, ['سباك']);
      expect(p.rating, 4.0);
    });
  });

  group('EmailAndPasswordCubit.login', () {
    late MockAuthRepo repo;
    setUp(() => repo = MockAuthRepo());

    Future<List<EmailAndPasswordState>> login(
      Either<AppFailure, void> result,
    ) async {
      when(
        () => repo.loginWithEmailAndPassword(
          email: 'a@test.com',
          password: '12345678',
        ),
      ).thenAnswer((_) async => result);
      final cubit = EmailAndPasswordCubit(repo);
      final states = <EmailAndPasswordState>[];
      final sub = cubit.stream.listen(states.add);

      await cubit.login(email: 'a@test.com', password: '12345678');
      await Future<void>.delayed(Duration.zero);
      await sub.cancel();
      await cubit.close();
      return states;
    }

    test('success', () async {
      final states = await login(const Right(null));
      expect(states.last, isA<EmailAndPasswordLoginSuccess>());
    });

    test('failure', () async {
      final states = await login(const Left(failure));
      expect(states, const [
        EmailAndPasswordLoading(),
        EmailAndPasswordFailure(failure),
      ]);
    });
  });

  group('HomeCubit', () {
    late MockHomeRepo repo;
    late HomeCubit cubit;

    setUp(() {
      repo = MockHomeRepo();
      cubit = HomeCubit(homeRepo: repo);
    });
    tearDown(() => cubit.close());

    void answer(Either<AppFailure, List<ServiceProviderModel>> result) {
      when(
        () => repo.getHomeData(sector: Sector.elBald, category: 'الكل'),
      ).thenAnswer((_) async => result);
    }

    test('getHomeData success', () async {
      answer(Right([ServiceProviderModel.fake()]));
      await cubit.getHomeData();
      expect(cubit.state, isA<HomeLoaded>());
      expect(cubit.allHerafiList, hasLength(1));
    });

    test('getHomeData failure', () async {
      answer(const Left(failure));
      await cubit.getHomeData();
      expect(cubit.state, isA<HomeError>());
    });

    test('selecting the same sector does nothing', () async {
      await cubit.selectSector(Sector.elBald);
      expect(cubit.state, isA<HomeInitial>());
      verifyZeroInteractions(repo);
    });
  });
}
