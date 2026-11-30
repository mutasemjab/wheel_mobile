import '../../../../core/bloc/data_cubit.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/prediction.dart';
import '../../domain/usecases/prediction_usecases.dart';

/// The signed-in fan's predictions. Provided app-wide so fixture cards can
/// show "توقعك 2–1"; refreshed when the account changes.
class MyPredictionsCubit extends DataCubit<MyPredictions> {
  MyPredictionsCubit(this._getMine, this._save, {super.refreshTrigger});

  final GetMyPredictions _getMine;
  final SavePrediction _save;

  @override
  Future<Result<MyPredictions>> fetch({required bool fromCache}) async =>
      // Personal data is never cached on disk.
      fromCache ? const Err(CacheFailure()) : _getMine();

  /// Saves and refreshes; returns the failure (if any) for the caller's UI.
  Future<Failure?> predict({
    required int fixtureId,
    required int us,
    required int them,
  }) async {
    final result = await _save(fixtureId: fixtureId, us: us, them: them);
    if (result.isSuccess) await refresh();
    return result.failureOrNull;
  }
}

class PredictionsLeaderboardCubit extends DataCubit<List<LeaderboardEntry>> {
  PredictionsLeaderboardCubit(this._getLeaderboard, {super.refreshTrigger});

  final GetPredictionsLeaderboard _getLeaderboard;

  @override
  Future<Result<List<LeaderboardEntry>>> fetch({required bool fromCache}) =>
      _getLeaderboard(fromCache: fromCache);
}
