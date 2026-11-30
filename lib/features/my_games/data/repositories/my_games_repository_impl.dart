import 'package:dio/dio.dart';

import '../../../../core/network/api_endpoints.dart';
import '../../../../core/result/guard.dart';
import '../../../../core/result/result.dart';
import '../../../../core/utils/json_parsing.dart';
import '../../domain/entities/fan_game.dart';
import '../../domain/repositories/my_games_repository.dart';
import '../models/fan_game_model.dart';

class MyGamesRepositoryImpl implements MyGamesRepository {
  MyGamesRepositoryImpl(this._dio, {required this.hasSession});

  final Dio _dio;
  final Future<bool> Function() hasSession;

  @override
  Future<Result<MyGames>> getGames() => guard(() async {
    if (!await hasSession()) return const MyGames();
    final r = await _dio.get<Object?>(ApiEndpoints.accountGames);
    return FanGameModel.listFromJson(r.data);
  });

  @override
  Future<Result<FanGame>> save(FanGame game) => guard(() async {
    final body = FanGameModel.toJson(game);
    final id = game.id;
    final r = id == null
        ? await _dio.post<Object?>(ApiEndpoints.accountGames, data: body)
        : await _dio.put<Object?>(ApiEndpoints.accountGame(id), data: body);
    return FanGameModel.fromJson(dataOf(r.data));
  });

  @override
  Future<Result<void>> delete(int id) =>
      guard(() => _dio.delete<Object?>(ApiEndpoints.accountGame(id)));
}
