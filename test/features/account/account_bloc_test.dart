import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wheel_mobile/core/error/failures.dart';
import 'package:wheel_mobile/core/result/result.dart';
import 'package:wheel_mobile/features/account/domain/entities/fan.dart';
import 'package:wheel_mobile/features/account/domain/repositories/account_repository.dart';
import 'package:wheel_mobile/features/account/domain/usecases/account_usecases.dart';
import 'package:wheel_mobile/features/account/presentation/bloc/account_bloc.dart';

class _MockRepo extends Mock implements AccountRepository {}

const _fan = Fan(id: 1, name: 'مشجع', email: 'fan@example.com');

void main() {
  late _MockRepo repo;
  late StreamController<void> expired;

  setUp(() {
    repo = _MockRepo();
    expired = StreamController<void>.broadcast();
  });

  tearDown(() => expired.close());

  AccountBloc build() => AccountBloc(
    register: RegisterFan(repo),
    login: LoginFan(repo),
    restore: RestoreFanSession(repo),
    updateProfile: UpdateFanProfile(repo),
    changePassword: ChangeFanPassword(repo),
    logout: LogoutFan(repo),
    deleteAccount: DeleteFanAccount(repo),
    sessionExpired: expired.stream,
  );

  const signedIn = AccountState(status: AccountStatus.signedIn, fan: _fan);

  blocTest<AccountBloc, AccountState>(
    'restores a stored session, or starts as guest',
    build: () {
      when(() => repo.restore()).thenAnswer((_) async => const Success(null));
      return build();
    },
    act: (b) => b.add(const AccountStarted()),
    expect: () => [const AccountState(status: AccountStatus.guest)],
  );

  blocTest<AccountBloc, AccountState>(
    'register signs the fan in',
    build: () {
      when(
        () => repo.register(
          name: 'مشجع',
          email: 'fan@example.com',
          password: 'secret-123',
          passwordConfirmation: 'secret-123',
        ),
      ).thenAnswer((_) async => const Success(_fan));
      return build();
    },
    seed: () => const AccountState(status: AccountStatus.guest),
    act: (b) => b.add(
      const AccountRegisterRequested(
        name: ' مشجع ',
        email: 'fan@example.com ',
        password: 'secret-123',
        passwordConfirmation: 'secret-123',
      ),
    ),
    expect: () => [
      const AccountState(status: AccountStatus.guest, busy: true),
      signedIn,
    ],
  );

  blocTest<AccountBloc, AccountState>(
    'a wrong login keeps the guest state with the failure',
    build: () {
      when(
        () => repo.login(email: 'fan@example.com', password: 'bad'),
      ).thenAnswer((_) async => const Err(ValidationFailure()));
      return build();
    },
    seed: () => const AccountState(status: AccountStatus.guest),
    act: (b) => b.add(
      const AccountLoginRequested(email: 'fan@example.com', password: 'bad'),
    ),
    skip: 1,
    expect: () => [
      const AccountState(
        status: AccountStatus.guest,
        failure: ValidationFailure(),
      ),
    ],
  );

  blocTest<AccountBloc, AccountState>(
    'deleting the account returns to guest with a notice',
    build: () {
      when(
        () => repo.deleteAccount('secret-123'),
      ).thenAnswer((_) async => const Success(null));
      return build();
    },
    seed: () => signedIn,
    act: (b) => b.add(const AccountDeleteRequested('secret-123')),
    skip: 1,
    expect: () => [
      const AccountState(
        status: AccountStatus.guest,
        notice: AccountNotice.deleted,
      ),
    ],
  );

  blocTest<AccountBloc, AccountState>(
    'a wrong password on delete keeps the account',
    build: () {
      when(
        () => repo.deleteAccount('nope'),
      ).thenAnswer((_) async => const Err(ValidationFailure()));
      return build();
    },
    seed: () => signedIn,
    act: (b) => b.add(const AccountDeleteRequested('nope')),
    skip: 1,
    expect: () => [
      const AccountState(
        status: AccountStatus.signedIn,
        fan: _fan,
        failure: ValidationFailure(),
      ),
    ],
  );

  blocTest<AccountBloc, AccountState>(
    'an expired token signs the fan out',
    build: build,
    seed: () => signedIn,
    act: (_) => expired.add(null),
    expect: () => [
      const AccountState(
        status: AccountStatus.guest,
        failure: UnauthorizedFailure(),
      ),
    ],
  );
}
