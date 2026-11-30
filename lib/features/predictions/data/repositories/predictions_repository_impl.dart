import 'package:dio/dio.dart';

import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/cached_api.dart';
import '../../../../core/result/guard.dart';
import '../../../../core/result/result.dart';
import '../../../../core/utils/json_parsing.dart';
import '../../domain/entities/prediction.dart';
import '../../domain/repositories/predictions_repository.dart';
import '../models/prediction_model.dart';

class PredictionsRepositoryImpl implements PredictionsRepository {
  PredictionsRepositoryImpl(this._dio, this._api, {required this.hasSession});

  final Dio _dio;
  final CachedApi _api;

  /// Whether a fan is signed in (guests get an empty list without a request).
  final Future<bool> Function() hasSession;

  @override
  Future<Result<MyPredictions>> getMine() => guard(() async {
    if (!await hasSession()) return const MyPredictions();
    final r = await _dio.get<Object?>(ApiEndpoints.accountPredictions);
    return PredictionModel.mineFromJson(r.data);
  });

  @override
  Future<Result<Prediction>> save({
    required int fixtureId,
    required int us,
    required int them,
  }) => guard(() async {
    final r = await _dio.put<Object?>(
      ApiEndpoints.accountPrediction(fixtureId),
      data: {'us': us, 'them': them},
    );
    return PredictionModel.fromJson(dataOf(r.data));
  });

  @override
  Future<Result<List<LeaderboardEntry>>> leaderboard({
    bool fromCache = false,
  }) => guard(() async {
    final body = await _api.get(
      ApiEndpoints.predictionsLeaderboard,
      fromCache: fromCache,
    );
    return PredictionModel.leaderboardFromJson(body);
  });
}
