import '../../../../core/bloc/data_cubit.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/fan_game.dart';
import '../../domain/usecases/my_games_usecases.dart';

/// The fan's personal match log with totals.
class MyGamesCubit extends DataCubit<MyGames> {
  MyGamesCubit(this._get, this._save, this._delete);

  final GetMyGames _get;
  final SaveMyGame _save;
  final DeleteMyGame _delete;

  @override
  Future<Result<MyGames>> fetch({required bool fromCache}) async =>
      // Personal data is never cached on disk.
      fromCache ? const Err(CacheFailure()) : _get();

  /// Creates or updates; refreshes the list and totals on success.
  Future<Failure?> save(FanGame game) async {
    final result = await _save(game);
    if (result.isSuccess) await refresh();
    return result.failureOrNull;
  }

  Future<Failure?> delete(int id) async {
    final result = await _delete(id);
    if (result.isSuccess) await refresh();
    return result.failureOrNull;
  }
}
