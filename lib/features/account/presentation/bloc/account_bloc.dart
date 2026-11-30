import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/fan.dart';
import '../../domain/usecases/account_usecases.dart';

sealed class AccountEvent extends Equatable {
  const AccountEvent();

  @override
  List<Object?> get props => [];
}

/// App start: restore the fan session from a stored token.
final class AccountStarted extends AccountEvent {
  const AccountStarted();
}

final class AccountLoginRequested extends AccountEvent {
  const AccountLoginRequested({required this.email, required this.password});
  final String email;
  final String password;

  @override
  List<Object?> get props => [email, password];
}

final class AccountRegisterRequested extends AccountEvent {
  const AccountRegisterRequested({
    required this.name,
    required this.email,
    required this.password,
    required this.passwordConfirmation,
  });
  final String name;
  final String email;
  final String password;
  final String passwordConfirmation;

  @override
  List<Object?> get props => [name, email, password, passwordConfirmation];
}

final class AccountProfileSaved extends AccountEvent {
  const AccountProfileSaved({required this.name, this.favoritePlayer});
  final String name;
  final String? favoritePlayer;

  @override
  List<Object?> get props => [name, favoritePlayer];
}

final class AccountPasswordChanged extends AccountEvent {
  const AccountPasswordChanged({
    required this.currentPassword,
    required this.password,
    required this.passwordConfirmation,
  });
  final String currentPassword;
  final String password;
  final String passwordConfirmation;

  @override
  List<Object?> get props => [currentPassword, password, passwordConfirmation];
}

final class AccountLogoutRequested extends AccountEvent {
  const AccountLogoutRequested();
}

final class AccountDeleteRequested extends AccountEvent {
  const AccountDeleteRequested(this.password);
  final String password;

  @override
  List<Object?> get props => [password];
}

final class AccountSessionExpired extends AccountEvent {
  const AccountSessionExpired();
}

enum AccountStatus { unknown, guest, signedIn }

/// One-off outcome the UI turns into a SnackBar.
enum AccountNotice { profileSaved, passwordChanged, deleted, signedOut }

final class AccountState extends Equatable {
  const AccountState({
    this.status = AccountStatus.unknown,
    this.fan,
    this.busy = false,
    this.failure,
    this.notice,
  });

  final AccountStatus status;
  final Fan? fan;
  final bool busy;
  final Failure? failure;
  final AccountNotice? notice;

  bool get isSignedIn => status == AccountStatus.signedIn && fan != null;

  @override
  List<Object?> get props => [status, fan, busy, failure, notice];
}

class AccountBloc extends Bloc<AccountEvent, AccountState> {
  AccountBloc({
    required RegisterFan register,
    required LoginFan login,
    required RestoreFanSession restore,
    required UpdateFanProfile updateProfile,
    required ChangeFanPassword changePassword,
    required LogoutFan logout,
    required DeleteFanAccount deleteAccount,
    required Stream<void> sessionExpired,
  }) : _register = register,
       _login = login,
       _restore = restore,
       _updateProfile = updateProfile,
       _changePassword = changePassword,
       _logout = logout,
       _deleteAccount = deleteAccount,
       super(const AccountState()) {
    on<AccountStarted>(_onStarted, transformer: droppable());
    on<AccountLoginRequested>(_onLogin, transformer: droppable());
    on<AccountRegisterRequested>(_onRegister, transformer: droppable());
    on<AccountProfileSaved>(_onProfile, transformer: droppable());
    on<AccountPasswordChanged>(_onPassword, transformer: droppable());
    on<AccountLogoutRequested>(_onLogout, transformer: droppable());
    on<AccountDeleteRequested>(_onDelete, transformer: droppable());
    on<AccountSessionExpired>(_onExpired);
    _expiredSub = sessionExpired.listen(
      (_) => add(const AccountSessionExpired()),
    );
  }

  final RegisterFan _register;
  final LoginFan _login;
  final RestoreFanSession _restore;
  final UpdateFanProfile _updateProfile;
  final ChangeFanPassword _changePassword;
  final LogoutFan _logout;
  final DeleteFanAccount _deleteAccount;
  late final StreamSubscription<void> _expiredSub;

  static const AccountState _guest = AccountState(status: AccountStatus.guest);

  Future<void> _onStarted(
    AccountStarted event,
    Emitter<AccountState> emit,
  ) async {
    final result = await _restore();
    emit(switch (result) {
      Success(value: final fan?) => AccountState(
        status: AccountStatus.signedIn,
        fan: fan,
      ),
      Success() => _guest,
      Err(:final failure) => AccountState(
        status: AccountStatus.guest,
        failure: failure,
      ),
    });
  }

  Future<void> _onLogin(
    AccountLoginRequested event,
    Emitter<AccountState> emit,
  ) async {
    emit(_busy());
    _emitSignIn(
      await _login(email: event.email.trim(), password: event.password),
      emit,
    );
  }

  Future<void> _onRegister(
    AccountRegisterRequested event,
    Emitter<AccountState> emit,
  ) async {
    emit(_busy());
    _emitSignIn(
      await _register(
        name: event.name.trim(),
        email: event.email.trim(),
        password: event.password,
        passwordConfirmation: event.passwordConfirmation,
      ),
      emit,
    );
  }

  void _emitSignIn(Result<Fan> result, Emitter<AccountState> emit) =>
      emit(switch (result) {
        Success(:final value) => AccountState(
          status: AccountStatus.signedIn,
          fan: value,
        ),
        Err(:final failure) => AccountState(
          status: AccountStatus.guest,
          failure: failure,
        ),
      });

  Future<void> _onProfile(
    AccountProfileSaved event,
    Emitter<AccountState> emit,
  ) async {
    emit(_busy());
    final result = await _updateProfile(
      name: event.name.trim(),
      favoritePlayer: event.favoritePlayer,
    );
    emit(switch (result) {
      Success(:final value) => AccountState(
        status: AccountStatus.signedIn,
        fan: value,
        notice: AccountNotice.profileSaved,
      ),
      Err(:final failure) => _signedInWith(failure: failure),
    });
  }

  Future<void> _onPassword(
    AccountPasswordChanged event,
    Emitter<AccountState> emit,
  ) async {
    emit(_busy());
    final result = await _changePassword(
      currentPassword: event.currentPassword,
      password: event.password,
      passwordConfirmation: event.passwordConfirmation,
    );
    emit(switch (result) {
      Success() => _signedInWith(notice: AccountNotice.passwordChanged),
      Err(:final failure) => _signedInWith(failure: failure),
    });
  }

  Future<void> _onLogout(
    AccountLogoutRequested event,
    Emitter<AccountState> emit,
  ) async {
    await _logout();
    emit(
      const AccountState(
        status: AccountStatus.guest,
        notice: AccountNotice.signedOut,
      ),
    );
  }

  Future<void> _onDelete(
    AccountDeleteRequested event,
    Emitter<AccountState> emit,
  ) async {
    emit(_busy());
    final result = await _deleteAccount(event.password);
    emit(switch (result) {
      Success() => const AccountState(
        status: AccountStatus.guest,
        notice: AccountNotice.deleted,
      ),
      Err(:final failure) => _signedInWith(failure: failure),
    });
  }

  void _onExpired(AccountSessionExpired event, Emitter<AccountState> emit) {
    if (state.isSignedIn) {
      emit(
        const AccountState(
          status: AccountStatus.guest,
          failure: UnauthorizedFailure(),
        ),
      );
    }
  }

  AccountState _busy() =>
      AccountState(status: state.status, fan: state.fan, busy: true);

  AccountState _signedInWith({Failure? failure, AccountNotice? notice}) =>
      AccountState(
        status: AccountStatus.signedIn,
        fan: state.fan,
        failure: failure,
        notice: notice,
      );

  @override
  Future<void> close() async {
    await _expiredSub.cancel();
    return super.close();
  }
}
