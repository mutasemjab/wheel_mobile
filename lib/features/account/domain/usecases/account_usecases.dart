import '../../../../core/result/result.dart';
import '../entities/fan.dart';
import '../repositories/account_repository.dart';

class RegisterFan {
  const RegisterFan(this._repository);
  final AccountRepository _repository;

  Future<Result<Fan>> call({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) => _repository.register(
    name: name,
    email: email,
    password: password,
    passwordConfirmation: passwordConfirmation,
  );
}

class LoginFan {
  const LoginFan(this._repository);
  final AccountRepository _repository;

  Future<Result<Fan>> call({required String email, required String password}) =>
      _repository.login(email: email, password: password);
}

class RestoreFanSession {
  const RestoreFanSession(this._repository);
  final AccountRepository _repository;

  Future<Result<Fan?>> call() => _repository.restore();
}

class UpdateFanProfile {
  const UpdateFanProfile(this._repository);
  final AccountRepository _repository;

  Future<Result<Fan>> call({required String name, String? favoritePlayer}) =>
      _repository.updateProfile(name: name, favoritePlayer: favoritePlayer);
}

class ChangeFanPassword {
  const ChangeFanPassword(this._repository);
  final AccountRepository _repository;

  Future<Result<void>> call({
    required String currentPassword,
    required String password,
    required String passwordConfirmation,
  }) => _repository.changePassword(
    currentPassword: currentPassword,
    password: password,
    passwordConfirmation: passwordConfirmation,
  );
}

class LogoutFan {
  const LogoutFan(this._repository);
  final AccountRepository _repository;

  Future<void> call() => _repository.logout();
}

class DeleteFanAccount {
  const DeleteFanAccount(this._repository);
  final AccountRepository _repository;

  Future<Result<void>> call(String password) =>
      _repository.deleteAccount(password);
}
