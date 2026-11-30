import '../../../../core/result/result.dart';
import '../entities/prediction.dart';
import '../repositories/predictions_repository.dart';

class GetMyPredictions {
  const GetMyPredictions(this._repository);
  final PredictionsRepository _repository;

  Future<Result<MyPredictions>> call() => _repository.getMine();
}

class SavePrediction {
  const SavePrediction(this._repository);
  final PredictionsRepository _repository;

  Future<Result<Prediction>> call({
    required int fixtureId,
    required int us,
    required int them,
  }) => _repository.save(fixtureId: fixtureId, us: us, them: them);
}

class GetPredictionsLeaderboard {
  const GetPredictionsLeaderboard(this._repository);
  final PredictionsRepository _repository;

  Future<Result<List<LeaderboardEntry>>> call({bool fromCache = false}) =>
      _repository.leaderboard(fromCache: fromCache);
}
