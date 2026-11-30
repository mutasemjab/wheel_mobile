import '../../../../core/result/result.dart';
import '../entities/prediction.dart';

abstract interface class PredictionsRepository {
  /// The signed-in fan's predictions (empty for guests).
  Future<Result<MyPredictions>> getMine();

  Future<Result<Prediction>> save({
    required int fixtureId,
    required int us,
    required int them,
  });

  Future<Result<List<LeaderboardEntry>>> leaderboard({bool fromCache = false});
}
