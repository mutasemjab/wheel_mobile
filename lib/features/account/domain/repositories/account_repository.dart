import '../../../../core/result/result.dart';
import '../entities/fan.dart';

abstract interface class AccountRepository {
  /// Fires when the server rejects the stored token (it is already cleared).
  Stream<void> get sessionExpired;

  Future<Result<Fan>> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
  });

  Future<Result<Fan>> login({required String email, required String password});

  /// The signed-in fan from the stored token, or null for guests.
  Future<Result<Fan?>> restore();

  Future<Result<Fan>> updateProfile({
    required String name,
    String? favoritePlayer,
  });

  Future<Result<void>> changePassword({
    required String currentPassword,
    required String password,
    required String passwordConfirmation,
  });

  Future<void> logout();

  /// Permanently deletes the account and all its data.
  Future<Result<void>> deleteAccount(String password);

  /// Whether a fan token is stored (no network).
  Future<bool> hasSession();
}
