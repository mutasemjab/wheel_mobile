import '../../../../core/error/error_mapper.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/result/guard.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/fan.dart';
import '../../domain/repositories/account_repository.dart';
import '../datasources/account_local_data_source.dart';
import '../datasources/account_remote_data_source.dart';

class AccountRepositoryImpl implements AccountRepository {
  AccountRepositoryImpl({
    required AccountRemoteDataSource remote,
    required AccountLocalDataSource local,
    required Future<String> Function() deviceName,
    required Stream<void> sessionExpired,
  }) : _remote = remote,
       _local = local,
       _deviceName = deviceName,
       _sessionExpired = sessionExpired;

  final AccountRemoteDataSource _remote;
  final AccountLocalDataSource _local;
  final Future<String> Function() _deviceName;
  final Stream<void> _sessionExpired;

  @override
  Stream<void> get sessionExpired => _sessionExpired;

  @override
  Future<Result<Fan>> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) => guard(() async {
    final r = await _remote.register(
      name: name,
      email: email,
      password: password,
      passwordConfirmation: passwordConfirmation,
      deviceName: await _deviceName(),
    );
    await _local.save(r.token, r.fan);
    return r.fan;
  });

  @override
  Future<Result<Fan>> login({
    required String email,
    required String password,
  }) => guard(() async {
    final r = await _remote.login(
      email: email,
      password: password,
      deviceName: await _deviceName(),
    );
    await _local.save(r.token, r.fan);
    return r.fan;
  });

  @override
  Future<Result<Fan?>> restore() async {
    if (!await hasSession()) return const Success(null);
    try {
      final fan = await _remote.me();
      await _local.saveFan(fan);
      return Success(fan);
    } on Exception catch (e) {
      return switch (ErrorMapper.map(e)) {
        UnauthorizedFailure() || ForbiddenFailure() => await _signedOut(),
        // Offline: keep the last known profile so the session survives.
        NetworkFailure() || ServerFailure() => Success(_local.readFan()),
        final failure => Err(failure),
      };
    }
  }

  Future<Result<Fan?>> _signedOut() async {
    await _local.clear();
    return const Success(null);
  }

  @override
  Future<Result<Fan>> updateProfile({
    required String name,
    String? favoritePlayer,
  }) => guard(() async {
    final fan = await _remote.updateProfile(
      name: name,
      favoritePlayer: favoritePlayer,
    );
    await _local.saveFan(fan);
    return fan;
  });

  @override
  Future<Result<void>> changePassword({
    required String currentPassword,
    required String password,
    required String passwordConfirmation,
  }) => guard(
    () => _remote.changePassword(
      currentPassword: currentPassword,
      password: password,
      passwordConfirmation: passwordConfirmation,
    ),
  );

  @override
  Future<void> logout() async {
    try {
      await _remote.logout();
    } on Exception {
      // Best effort: the token is cleared locally regardless.
    }
    await _local.clear();
  }

  @override
  Future<Result<void>> deleteAccount(String password) => guard(() async {
    await _remote.deleteAccount(password);
    await _local.clear();
  });

  @override
  Future<bool> hasSession() async {
    final token = await _local.readToken();
    return token != null && token.isNotEmpty;
  }
}
